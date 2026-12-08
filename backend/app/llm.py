import json
import logging
import time
from typing import TypeVar

import httpx2
import openai
from openai import NOT_GIVEN, OpenAI
from openai.types.chat import ChatCompletionMessage
from pydantic import BaseModel, ValidationError

from app.config import BACKEND_DIR, Settings
from app.meetings import today_paris
from app.models import ConvocationChoice, ConvocationText, MeetingToolChoice
from app.tools import CLARIFICATION_TOOL, tool_handlers, tools

logger = logging.getLogger("ffk.llm")
OutputModel = TypeVar("OutputModel", bound=BaseModel)


class LLMError(Exception):
    """Échec d'un appel LLM, avec un message destiné à l'utilisateur et un code HTTP."""

    def __init__(self, message: str, status_code: int = 502):
        super().__init__(message)
        self.message = message
        self.status_code = status_code


def to_llm_error(exc: openai.APIError) -> LLMError:
    """Traduit les erreurs du SDK en messages qui indiquent quel paramètre vérifier."""
    if isinstance(exc, (openai.AuthenticationError, openai.PermissionDeniedError)):
        return LLMError("Clé refusée par le fournisseur LLM : vérifiez LLM_API_KEY.")
    if isinstance(exc, openai.NotFoundError):
        return LLMError(
            "Modèle ou adresse introuvable chez le fournisseur : vérifiez LLM_MODEL et LLM_BASE_URL."
        )
    if isinstance(exc, openai.RateLimitError):
        return LLMError("Quota du fournisseur LLM atteint. Réessayez plus tard.", 429)
    if isinstance(exc, openai.APITimeoutError):
        return LLMError("Le fournisseur LLM n'a pas répondu à temps.", 504)
    if isinstance(exc, openai.APIConnectionError):
        return LLMError("Fournisseur LLM injoignable : vérifiez LLM_BASE_URL.")
    if isinstance(exc, openai.BadRequestError):
        return LLMError(
            "Requête refusée par le fournisseur LLM (le modèle accepte-t-il le mode JSON ?). "
            "Détail dans les logs du backend."
        )
    return LLMError("Erreur du fournisseur LLM. Détail dans les logs du backend.")


class LLMService:
    """Appels à un fournisseur compatible avec l'API OpenAI « chat/completions »."""

    def __init__(self, settings: Settings):
        self.settings = settings

    def choose_meeting(self, request: str) -> ConvocationChoice:
        data = {
            "request": request,
            "reference_date": today_paris().isoformat(),
        }
        message = self.run("choose-tool", data, tools, MeetingToolChoice)
        tool_calls = message.tool_calls or []
        if not tool_calls:
            choice = self.validate_output(message.content, MeetingToolChoice)
            return ConvocationChoice(clarification=choice.clarification)
        if len(tool_calls) != 1:
            return ConvocationChoice(clarification="Quelle réunion souhaitez-vous choisir ?")

        tool_call = tool_calls[0]
        if tool_call.type != "function":
            raise LLMError("Le modèle a demandé un type d'outil non pris en charge.")
        name = tool_call.function.name
        if name == CLARIFICATION_TOOL:
            try:
                arguments = json.loads(tool_call.function.arguments)
                choice = MeetingToolChoice.model_validate(arguments)
            except (ValueError, ValidationError) as exc:
                logger.warning("llm_invalid_tool_arguments tool=%s error=%s", name, exc)
                raise LLMError("Les arguments de l'outil demandé par l'IA sont invalides.") from exc
            return ConvocationChoice(clarification=choice.clarification)
        handler = tool_handlers.get(name)
        if handler is None:
            logger.warning("llm_unknown_tool name=%s", name)
            raise LLMError("Le modèle a demandé un outil inconnu.")
        try:
            arguments = json.loads(tool_call.function.arguments)
            if not isinstance(arguments, dict):
                raise ValueError("Les arguments doivent être un objet JSON.")
            meeting = handler(**arguments)
        except LookupError as exc:
            return ConvocationChoice(clarification=str(exc))
        except (ValueError, TypeError) as exc:
            logger.warning("llm_invalid_tool_arguments tool=%s error=%s", name, exc)
            raise LLMError("Les arguments de l'outil demandé par l'IA sont invalides.") from exc

        message = self.run(
            "generer-convocation",
            {"meeting": meeting.model_dump(mode="json"), "request": request},
            None,
            ConvocationText,
        )
        text = self.validate_output(message.content, ConvocationText)
        return ConvocationChoice(meeting_id=meeting.id, text=text.text)

    @staticmethod
    def validate_output(content: str | None, output_type: type[OutputModel]) -> OutputModel:
        try:
            return output_type.model_validate_json(content or "")
        except ValidationError as exc:
            logger.error("llm_invalid_output output=%r", (content or "")[:300])
            raise LLMError(
                "La réponse IA ne respecte pas le format attendu. Réessayez ou adaptez le prompt."
            ) from exc

    def run(
        self, prompt_name: str, data: dict, tools, output_type: type[BaseModel]
    ) -> ChatCompletionMessage:
        """Envoie le prompt prompts/<prompt_name>.md et les données au fournisseur."""
        settings = self.settings
        api_key = settings.llm_api_key.get_secret_value()
        if not (settings.llm_base_url and settings.llm_model and api_key):
            logger.warning("llm_not_configured prompt=%s", prompt_name)
            raise LLMError("LLM non configuré : renseignez LLM_BASE_URL, LLM_MODEL et LLM_API_KEY.", 503)
        if settings.llm_base_url.rstrip("/").endswith("/chat/completions"):
            logger.warning("llm_bad_base_url base_url=%s", settings.llm_base_url)
            raise LLMError(
                "LLM_BASE_URL doit s'arrêter avant « /chat/completions » (ex. https://fournisseur/v1) : "
                "le SDK ajoute ce chemin lui-même.",
                503,
            )

        prompt = (BACKEND_DIR / "prompts" / f"{prompt_name}.md").read_text(encoding="utf-8")
        if tools:
            # Pas de schéma JSON ici : son titre (« MeetingToolChoice ») est pris par le modèle pour un outil.
            prompt += "\n\nRéponds toujours en appelant exactement un des outils listés, sans texte libre."
        else:
            schema = json.dumps(output_type.model_json_schema(), ensure_ascii=False)
            prompt += f"\n\nRéponds uniquement avec un objet JSON conforme à ce schéma :\n{schema}"

        started = time.perf_counter()
        logger.info("llm_call prompt=%s model=%s", prompt_name, settings.llm_model)
        try:
            # Une relance absorbe les coupures de connexion ponctuelles (backoff du SDK).
            with OpenAI(
                base_url=settings.llm_base_url,
                api_key=api_key,
                timeout=httpx2.Timeout(60, connect=10),
                max_retries=1,
            ) as client:
                response = client.chat.completions.create(
                    model=settings.llm_model,
                    messages=[
                        {"role": "system", "content": prompt},
                        {"role": "user", "content": json.dumps(data, ensure_ascii=False)},
                    ],
                    tools=tools if tools else NOT_GIVEN,
                    # Certains fournisseurs (Groq) refusent le mode JSON combiné aux appels d'outils.
                    response_format=NOT_GIVEN if tools else {"type": "json_object"},
                )
        except openai.APIError as exc:
            logger.error(
                "llm_failed prompt=%s model=%s error=%s detail=%s cause=%r",
                prompt_name,
                settings.llm_model,
                type(exc).__name__,
                exc,
                exc.__cause__,
            )
            raise to_llm_error(exc) from exc

        logger.info(
            "llm_ok prompt=%s model=%s duration=%.1fs",
            prompt_name,
            settings.llm_model,
            time.perf_counter() - started,
        )
        return response.choices[0].message
