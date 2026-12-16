import httpx
from app.config import settings


class EvolutionClient:
    async def send_text(self, instance: str, number: str, text: str) -> dict:
        url = f"{settings.evolution_base_url.rstrip('/')}/message/sendText/{instance}"
        async with httpx.AsyncClient(timeout=20) as client:
            response = await client.post(
                url,
                headers={"apikey": settings.evolution_api_key},
                json={"number": number, "text": text},
            )
            response.raise_for_status()
            return response.json()
