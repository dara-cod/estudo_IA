
import json
import re
from datetime import datetime, timedelta
from zoneinfo import ZoneInfo

from app.services.ollama import OllamaService


TIMEZONE = ZoneInfo("America/Bahia")

ALLOWED_INTENTS = {
    "create_event",
    "update_event",
    "delete_event",
    "create_task",
    "check_availability",
    "unknown",
}

ENTITY_FIELDS = {
    "description",
    "date",
    "time",
    "attendee",
}

REQUIRED_FIELDS = {
    "create_event": ["description", "date", "time"],
    "update_event": ["description"],
    "delete_event": ["description", "date"],
    "create_task": ["description"],
    "check_availability": ["date", "time"],
    "unknown": [],
}


class IntentClassifier:
    def __init__(self):
        self.ollama = OllamaService()

    def build_prompt(self):
        current_date = datetime.now(TIMEZONE).date().isoformat()

        return f"""
Você é um extrator de intenções e entidades de um assistente pessoal.

Data atual: {current_date}.
Fuso horário: America/Bahia.

Interprete a mensagem e retorne exclusivamente JSON válido.

INTENÇÕES PERMITIDAS:
- create_event
- update_event
- delete_event
- create_task
- check_availability
- unknown

REGRAS DE EXTRAÇÃO:

1. Identifique a intenção principal da mensagem.
2. Extraia informações somente quando estiverem presentes.
3. Converta datas relativas para YYYY-MM-DD.
4. Converta horários para HH:MM.
5. Identifique participantes quando mencionados.
6. Nunca invente informações.

REGRAS POR INTENÇÃO:

create_event:
- description: tipo de compromisso, por exemplo "reunião".
- date: data do compromisso.
- time: horário do compromisso.
- attendee: participante, se mencionado.

update_event:
- description: compromisso que será alterado.
- date e time: novos valores solicitados, quando informados.
- attendee: participante, se mencionado.

delete_event:
- description: compromisso que será cancelado.
- date: data do compromisso, quando informada.
- time: horário, quando informado.
- attendee: participante, quando mencionado.

create_task:
- description: atividade que deverá ser realizada.
- date: prazo, quando informado.
- time: horário, quando informado.

check_availability:
- date: data consultada.
- time: horário consultado.

unknown:
- Não extraia entidades.
- Retorne todos os campos como null.

REGRAS DE FORMATO:

- Use exclusivamente os campos description, date, time e attendee.
- Todos os quatro campos devem estar presentes.
- Campos não identificados devem receber null.
- Retorne exclusivamente JSON válido.

ESTRUTURA OBRIGATÓRIA:
{{
    "intent": "create_event",
    "entities": {{
        "description": null,
        "date": null,
        "time": null,
        "attendee": null
    }},
    "missing_fields": []
}}
"""

    def extract_date(self, message):
        today = datetime.now(TIMEZONE).date()
        normalized = message.lower()

        if "depois de amanhã" in normalized:
            return (today + timedelta(days=2)).isoformat()

        if "amanhã" in normalized:
            return (today + timedelta(days=1)).isoformat()

        if "hoje" in normalized:
            return today.isoformat()

        weekdays = {
            "segunda-feira": 0,
            "terça-feira": 1,
            "terca-feira": 1,
            "quarta-feira": 2,
            "quinta-feira": 3,
            "sexta-feira": 4,
            "sábado": 5,
            "sabado": 5,
            "domingo": 6,
        }

        for name, weekday in weekdays.items():
            if name in normalized:
                days_ahead = (weekday - today.weekday()) % 7

                if days_ahead == 0:
                    days_ahead = 7

                return (today + timedelta(days=days_ahead)).isoformat()

        return None

    def extract_time(self, message):
        match = re.search(
            r"\b(?:às?\s*)?(\d{1,2})(?::(\d{2}))?\s*h(?:oras?)?\b",
            message.lower(),
        )

        if not match:
            return None

        hour = int(match.group(1))
        minute = int(match.group(2) or 0)

        if hour > 23 or minute > 59:
            return None

        return f"{hour:02d}:{minute:02d}"

    def extract_event_description(self, message):
        event_types = [
            "reunião",
            "reuniao",
            "consulta",
            "compromisso",
            "entrevista",
            "aula",
            "evento",
        ]

        normalized = message.lower()

        for event_type in event_types:
            if event_type in normalized:
                return event_type

        return None

    def normalize_result(self, result):
        if not isinstance(result, dict):
            raise ValueError(
                "A resposta do Ollama não é um objeto JSON."
            )

        intent = result.get("intent")

        if intent not in ALLOWED_INTENTS:
            raise ValueError(
                "Ollama retornou uma intenção inválida."
            )

        entities = result.get("entities")

        if not isinstance(entities, dict):
            entities = {}

        # Compatibilidade com respostas antigas do modelo.
        if not entities.get("description") and entities.get("compromise"):
            entities["description"] = entities["compromise"]

        normalized_entities = {
            field: entities.get(field)
            for field in ENTITY_FIELDS
        }

        required_fields = REQUIRED_FIELDS[intent]

        missing_fields = [
            field
            for field in required_fields
            if not normalized_entities.get(field)
        ]

        return {
            "intent": intent,
            "entities": normalized_entities,
            "missing_fields": missing_fields,
        }

    async def classify(self, message: str):
        response = await self.ollama.chat(
            system_prompt=self.build_prompt(),
            user_message=message,
        )

        try:
            result = json.loads(response)
        except (json.JSONDecodeError, TypeError):
            raise ValueError(
                "O Ollama retornou um JSON inválido."
            )

        result = self.normalize_result(result)

        entities = result["entities"]
        intent = result["intent"]

        # Extração determinística de datas.
        extracted_date = self.extract_date(message)

        if extracted_date:
            entities["date"] = extracted_date

        # Extração determinística de horários.
        extracted_time = self.extract_time(message)

        if extracted_time:
            entities["time"] = extracted_time

        # Recupera a descrição de eventos quando o modelo não extrai.
        if intent in {"create_event", "delete_event"}:
            if not entities["description"]:
                entities["description"] = (
                    self.extract_event_description(message)
                )

        # Recalcula os campos obrigatórios usando Python.
        result["missing_fields"] = [
            field
            for field in REQUIRED_FIELDS[intent]
            if not entities.get(field)
        ]

        return result
