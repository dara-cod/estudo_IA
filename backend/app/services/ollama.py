
import httpx

from app.config import settings


class OllamaService:

    def __init__(self, model: str = "qwen2.5:3b"):
        self.model = model
        self.base_url = settings.ollama_base_url.rstrip("/")

    async def chat(
        self,
        system_prompt: str,
        user_message: str
    ) -> str:

        payload = {
            "model": self.model,
            "stream": False,
            "format": "json",
            "options": {
                "temperature": 0
            },
            "messages": [
                {
                    "role": "system",
                    "content": system_prompt
                },
                {
                    "role": "user",
                    "content": user_message
                }
            ]
        }

        async with httpx.AsyncClient(timeout=120) as client:
            response = await client.post(
                f"{self.base_url}/api/chat",
                json=payload
            )

            response.raise_for_status()

            return response.json()["message"]["content"]


async def generate(prompt: str, model: str = "qwen2.5:3b") -> str:
    """Mantém compatibilidade com chamadas antigas do /api/generate."""

    async with httpx.AsyncClient(timeout=120) as client:
        response = await client.post(
            f"{settings.ollama_base_url.rstrip('/')}/api/generate",
            json={
                "model": model,
                "prompt": prompt,
                "stream": False
            },
        )

        response.raise_for_status()

        return response.json()["response"]
