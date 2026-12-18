
import json
import urllib.request

url = "http://ollama:11434/api/chat"

payload = {
    "model": "qwen2.5:3b",
    "stream": False,
    "format": "json",
    "options": {
        "temperature": 0
    },
    "messages": [
        {
            "role": "system",
            "content": """
Você é um extrator de intenções e entidades de um assistente pessoal.

Data atual: 2026-12-16.
Fuso horário: America/Bahia.

Sua responsabilidade é interpretar a mensagem e retornar dados estruturados.
Nunca execute ações.

INTENÇÕES PERMITIDAS:
- create_event
- update_event
- delete_event
- create_task
- check_availability
- unknown

REGRAS:
1. Identifique a intenção principal.
2. Extraia a descrição do compromisso ou tarefa.
3. Converta datas relativas em formato YYYY-MM-DD.
4. Converta horários para HH:MM.
5. Identifique participantes quando mencionados.
6. Não invente informações.
7. Para create_event, description, date e time são obrigatórios.
8. Se algum campo obrigatório estiver ausente, adicione seu nome em missing_fields.
9. Retorne exclusivamente JSON válido.

ESTRUTURA:
{
  "intent": "create_event",
  "entities": {
    "description": null,
    "date": null,
    "time": null,
    "attendee": null
  },
  "missing_fields": []
}
"""
        },
        {
            "role": "user",
            "content": "Amanhã às 14h, marque uma reunião com João."
        }
    ]
}

request = urllib.request.Request(
    url,
    data=json.dumps(payload).encode("utf-8"),
    headers={"Content-Type": "application/json"}
)

with urllib.request.urlopen(request, timeout=120) as response:
    result = json.loads(response.read())

print(json.dumps(
    json.loads(result["message"]["content"]),
    indent=2,
    ensure_ascii=False
))
