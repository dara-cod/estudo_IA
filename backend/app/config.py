from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    app_env: str = "development"
    app_timezone: str = "America/Bahia"
    database_url: str
    redis_url: str
    evolution_base_url: str
    evolution_api_key: str
    webhook_shared_secret: str
    ollama_base_url: str = "http://ollama:11434"
    allowed_whatsapp_number: str

    model_config = SettingsConfigDict(case_sensitive=False, extra="ignore")


settings = Settings()
