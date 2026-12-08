import json

import httpx2
import pytest
from openai import OpenAI
from pydantic import SecretStr

import app.llm as llm_module
from app.meetings import load_meetings


def completion(*, content=None, calls=None):
    message = {"role": "assistant", "content": content}
    if calls is not None:
        message["tool_calls"] = [
            {"id": f"call_{index}", "type": "function", "function": {"name": name, "arguments": arguments}}
            for index, (name, arguments) in enumerate(calls)
        ]
    return {
        "id": "test",
        "object": "chat.completion",
        "created": 0,
        "model": "test-model",
        "choices": [{"index": 0, "message": message, "finish_reason": "tool_calls" if calls else "stop"}],
    }


@pytest.fixture
def provider(app, monkeypatch):
    settings = app.state.llm.settings
    settings.llm_base_url = "https://llm.test/v1"
    settings.llm_model = "test-model"
    settings.llm_api_key = SecretStr("fake-key")
    responses = []
    requests = []

    def handle(request):
        requests.append(json.loads(request.content))
        return httpx2.Response(200, json=responses.pop(0))

    transport = httpx2.MockTransport(handle)
    monkeypatch.setattr(
        llm_module,
        "OpenAI",
        lambda **kwargs: OpenAI(**kwargs, http_client=httpx2.Client(transport=transport)),
    )
    return responses, requests


def generate(client):
    return client.post("/api/documents/generate", json={"request": "Prépare une convocation."})


@pytest.mark.parametrize("by_date", [False, True])
def test_tool_finds_meeting_and_second_call_receives_only_that_meeting(client, provider, by_date):
    responses, requests = provider
    meeting = load_meetings()[0]
    name = "get_meeting_by_date" if by_date else "get_next_meeting"
    args = {"meeting_date": meeting.meeting_date.isoformat()} if by_date else {}
    responses.extend([
        completion(calls=[(name, json.dumps(args))]),
        completion(content=json.dumps({"text": "Madame, Monsieur,\n\nInvitation de test."})),
    ])

    response = generate(client)

    assert response.status_code == 200
    assert response.json()["meeting"]["id"] == meeting.id
    assert response.json()["text"].endswith("Invitation de test.")
    assert len(requests) == 2
    first_data = json.loads(requests[0]["messages"][1]["content"])
    assert "meetings" not in first_data and "meeting" not in first_data
    assert requests[0]["tools"]
    second_data = json.loads(requests[1]["messages"][1]["content"])
    assert second_data["meeting"]["id"] == meeting.id
    assert "meetings" not in second_data
    assert "tools" not in requests[1]


def test_clarification_without_tool_needs_no_second_call(client, provider):
    responses, requests = provider
    responses.append(completion(content=json.dumps({"clarification": "Quelle date ?"})))
    response = generate(client)
    assert response.status_code == 200
    assert response.json()["clarification"] == "Quelle date ?"
    assert len(requests) == 1


def test_clarification_tool_needs_no_second_call(client, provider):
    responses, requests = provider
    responses.append(completion(calls=[("ask_clarification", '{"clarification":"Quelle date ?"}')]))
    response = generate(client)
    assert response.status_code == 200
    assert response.json()["clarification"] == "Quelle date ?"
    assert len(requests) == 1


def test_missing_meeting_returns_clarification(client, provider):
    responses, requests = provider
    responses.append(completion(calls=[("get_meeting_by_date", '{"meeting_date":"2000-01-01"}')]))
    response = generate(client)
    assert response.status_code == 200
    assert "Aucune réunion" in response.json()["clarification"]
    assert len(requests) == 1


def test_multiple_tool_calls_request_clarification(client, provider):
    responses, requests = provider
    responses.append(completion(calls=[("get_next_meeting", "{}"), ("get_next_meeting", "{}")]))
    response = generate(client)
    assert response.status_code == 200
    assert response.json()["clarification"]
    assert len(requests) == 1
    assert client.get("/api/documents").json() == []


@pytest.mark.parametrize(
    "name,arguments",
    [
        ("unknown", "{}"),
        ("get_meeting_by_date", "not JSON"),
        ("get_meeting_by_date", '{"meeting_date":"invalid"}'),
        ("get_meeting_by_date", '{"unexpected":"value"}'),
        ("get_next_meeting", "[]"),
    ],
)
def test_invalid_tool_call_is_rejected(client, provider, name, arguments):
    responses, requests = provider
    responses.append(completion(calls=[(name, arguments)]))
    assert generate(client).status_code == 502
    assert len(requests) == 1
    assert client.get("/api/documents").json() == []


@pytest.mark.parametrize("content", ['{"text":""}', "invalid JSON"])
def test_invalid_generated_text_is_rejected(client, provider, content):
    responses, requests = provider
    responses.extend([completion(calls=[("get_next_meeting", "{}")]), completion(content=content)])
    assert generate(client).status_code == 502
    assert len(requests) == 2
    assert client.get("/api/documents").json() == []
