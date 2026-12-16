import hmac
from fastapi import APIRouter, HTTPException, Request
from app.config import settings

router = APIRouter()


@router.post("/webhooks/evolution/{secret}", include_in_schema=False)
async def evolution_webhook(secret: str, request: Request) -> dict[str, bool]:
    if not hmac.compare_digest(secret, settings.webhook_shared_secret):
        raise HTTPException(status_code=404, detail="Not found")
    payload = await request.json()
    if not isinstance(payload, dict):
        raise HTTPException(status_code=400, detail="Invalid payload")
    # Próxima etapa: allowlist, filtro de grupos/mensagens próprias e deduplicação.
    return {"accepted": True}
