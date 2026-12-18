
from fastapi import FastAPI

from app.api.webhooks import router as webhook_router
from app.api.intent import router as intent_router

app = FastAPI(
    title="Assistente de WhatsApp",
    version="0.1.0",
)

app.include_router(webhook_router)
app.include_router(intent_router)


@app.get("/healthz", tags=["health"])
async def healthz() -> dict[str, str]:
    return {"status": "ok"}
