from datetime import date, datetime
from zoneinfo import ZoneInfo

from app.meetings import load_meetings
from app.models import Meeting

# Outil sans handler : permet au modèle de demander une précision sans inventer un appel d'outil.
CLARIFICATION_TOOL = "ask_clarification"


def get_meeting_by_date(meeting_date: str) -> Meeting:
    """Renvoie la première réunion de la date ISO donnée, par heure de début."""
    requested_date = date.fromisoformat(meeting_date)
    meetings = (meeting for meeting in load_meetings() if meeting.meeting_date == requested_date)
    meeting = min(meetings, key=lambda item: (item.start_time, item.id), default=None)
    if meeting is None:
        raise LookupError(f"Aucune réunion prévue le {requested_date.isoformat()}.")
    return meeting


def get_next_meeting() -> Meeting:
    """Renvoie la prochaine réunion à commencer, dans le fuseau horaire de Paris."""
    now = datetime.now(ZoneInfo("Europe/Paris"))
    meetings = (
        meeting
        for meeting in load_meetings(today=now.date())
        if (meeting.meeting_date, meeting.start_time) >= (now.date(), now.time())
    )
    meeting = min(
        meetings, key=lambda item: (item.meeting_date, item.start_time, item.id), default=None
    )
    if meeting is None:
        raise LookupError("Aucune réunion à venir dans le calendrier.")
    return meeting


tools = [
    {
        "type": "function",
        "function": {
            "name": "get_meeting_by_date",
            "description": (
                "Renvoie la première réunion d'une date, par heure de début. "
                "Une erreur est renvoyée si aucune réunion ne correspond."
            ),
            "parameters": {
                "type": "object",
                "properties": {
                    "meeting_date": {
                        "type": "string",
                        "format": "date",
                        "description": "Date de la réunion au format AAAA-MM-JJ.",
                    }
                },
                "required": ["meeting_date"],
                "additionalProperties": False,
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "get_next_meeting",
            "description": (
                "Renvoie la prochaine réunion à commencer, en heure de Paris. "
                "Une erreur est renvoyée si aucune réunion n'est à venir."
            ),
            "parameters": {
                "type": "object",
                "properties": {},
                "additionalProperties": False,
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": CLARIFICATION_TOOL,
            "description": (
                "À utiliser quand la demande ne permet pas d'identifier la réunion : "
                "pose une question à l'utilisateur pour clarifier la date."
            ),
            "parameters": {
                "type": "object",
                "properties": {
                    "clarification": {
                        "type": "string",
                        "description": "Question de clarification adressée à l'utilisateur.",
                    }
                },
                "required": ["clarification"],
                "additionalProperties": False,
            },
        },
    },
]

tool_handlers = {
    "get_meeting_by_date": get_meeting_by_date,
    "get_next_meeting": get_next_meeting,
}