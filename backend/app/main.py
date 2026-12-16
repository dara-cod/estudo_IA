from fastapi import FastAPI
from app.api.webhooks import router as webhook_router

app = FastAPI(title="WhatsApp Personal Assistant", version="0.1.0")
app.include_router(webhook_router)


@app.get("/healthz", tags=["health"])
async def healthz() -> dict[str, str]:
    return {"status": "ok"}
