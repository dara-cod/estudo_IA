from app.config import settings


def is_authorized_number(number: str) -> bool:
    normalized = "".join(c for c in number if c.isdigit())
    allowed = "".join(c for c in settings.allowed_whatsapp_number if c.isdigit())
    return bool(allowed) and normalized == allowed
