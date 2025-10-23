from pydantic_settings import BaseSettings

class Settings(BaseSettings):
    DAD_BASE_URL: str = "https://dad.remimediaventures.com"
    AUTH_ISSUER: str = "https://auth.remimediaventures.com"
    OIDC_AUDIENCE: str = "exoverse-internal"
    SERVICE_NAME: str = "dad-upgrader"
    LOG_LEVEL: str = "INFO"
    PORT: int = 8080

settings = Settings()
