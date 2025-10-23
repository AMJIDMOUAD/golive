from fastapi import APIRouter
from src.utils.config import settings
router = APIRouter()

@router.get("/_health")
async def health():
    return {"ok": True, "service": settings.SERVICE_NAME}

@router.get("/_meta")
async def meta():
    return {"service": settings.SERVICE_NAME, "audience": settings.OIDC_AUDIENCE}
