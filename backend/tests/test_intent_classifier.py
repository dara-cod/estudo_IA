
import pytest
from app.services.intent_classifier import IntentClassifier
import json
import re
from datetime import datetime, timedelta
from zoneinfo import ZoneInfo


@pytest.mark.asyncio
async def test_create_event_intent():
    classifier = IntentClassifier()

    result = await classifier.classify(
        "Amanhã às 14h, marque uma reunião com João."
    )

    assert result["intent"] == "create_event"
    assert result["entities"]["date"] is not None
    assert result["entities"]["time"] == "14:00"
    assert result["entities"]["attendee"] == "João"


@pytest.mark.parametrize(
    "message, expected_intent",
    [
        ("Mude a reunião com João para sexta-feira às 15h.", "update_event"),
        ("Cancele minha reunião com João amanhã.", "delete_event"),
        ("Crie uma tarefa para comprar pão amanhã.", "create_task"),
        ("Estou disponível amanhã às 10h?", "check_availability"),
        ("Qual é a capital da França?", "unknown"),
    ],
)
@pytest.mark.asyncio
async def test_other_intents(message, expected_intent):
    classifier = IntentClassifier()
    result = await classifier.classify(message)

    print(f"\nMensagem: {message}")
    print(f"Resultado: {result}")

    assert result["intent"] == expected_intent
    assert isinstance(result["entities"], dict)
    assert isinstance(result["missing_fields"], list)

    if expected_intent == "delete_event":
        assert (
            result["entities"].get("description")
            or result["entities"].get("compromise")
        )

    elif expected_intent == "create_task":
        assert result["entities"]["description"] == "comprar pão"

    elif expected_intent == "check_availability":
        assert result["entities"]["date"] is not None
        assert result["entities"]["time"] == "10:00"

    elif expected_intent == "unknown":
        assert result["entities"] == {
        "description": None,
        "date": None,
        "time": None,
        "attendee": None,
        }

@pytest.mark.parametrize(
    "message, expected_intent, expected_missing",
    [
        (
            "Marque uma reunião amanhã.",
            "create_event",
            ["time"],
        ),
        (
            "Marque uma reunião às 14h.",
            "create_event",
            ["date"],
        ),
        (
            "Cancele minha reunião.",
            "delete_event",
            ["date"],
        ),
        (
            "Estou disponível amanhã?",
            "check_availability",
            ["time"],
        ),
        (
            "Crie uma tarefa.",
            "create_task",
            ["description"],
        ),
    ],
)
@pytest.mark.asyncio
async def test_incomplete_messages(
    message,
    expected_intent,
    expected_missing,
):
    classifier = IntentClassifier()

    result = await classifier.classify(message)

    print(f"\nMensagem: {message}")
    print(f"Resultado: {result}")

    assert result["intent"] == expected_intent
    assert result["missing_fields"] == expected_missing
