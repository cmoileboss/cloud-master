from datetime import date, datetime, time

import pytest

import app.tools as tools_module
from app.meetings import load_meetings


@pytest.fixture
def meetings(monkeypatch):
    meeting = load_meetings(today=date(2026, 1, 1))[0]
    items = [
        meeting.model_copy(update={"id": 1, "meeting_date": date(2026, 1, 3), "start_time": time(9)}),
        meeting.model_copy(update={"id": 2, "meeting_date": date(2026, 1, 2), "start_time": time(15)}),
        meeting.model_copy(update={"id": 3, "meeting_date": date(2026, 1, 2), "start_time": time(10)}),
    ]
    monkeypatch.setattr(tools_module, "load_meetings", lambda today=None: items)
    return items


def test_get_meeting_by_date_returns_earliest_meeting(meetings):
    assert tools_module.get_meeting_by_date("2026-01-02").id == 3


def test_get_meeting_by_date_rejects_missing_or_invalid_date(meetings):
    with pytest.raises(LookupError, match="Aucune réunion"):
        tools_module.get_meeting_by_date("2026-01-04")
    with pytest.raises(ValueError):
        tools_module.get_meeting_by_date("date invalide")


def test_get_next_meeting_skips_started_meetings_in_paris(meetings, monkeypatch):
    class FrozenDateTime(datetime):
        @classmethod
        def now(cls, tz=None):
            return cls(2026, 1, 2, 11, 0, tzinfo=tz)

    monkeypatch.setattr(tools_module, "datetime", FrozenDateTime)
    assert tools_module.get_next_meeting().id == 2


def test_get_next_meeting_raises_when_none_are_upcoming(meetings, monkeypatch):
    class FrozenDateTime(datetime):
        @classmethod
        def now(cls, tz=None):
            return cls(2026, 1, 4, 12, 0, tzinfo=tz)

    monkeypatch.setattr(tools_module, "datetime", FrozenDateTime)
    with pytest.raises(LookupError, match="Aucune réunion à venir"):
        tools_module.get_next_meeting()
