from fastapi import APIRouter
from pydantic import BaseModel
from src.services import upgrade_service as svc

router = APIRouter()

class UpgradePlan(BaseModel):
    plan_id: str
    version_target: str

@router.post("/start")
async def start(plan: UpgradePlan):
    return await svc.snapshot_and_verify()

@router.post("/canary")
async def canary(plan: UpgradePlan, stage: int = 10):
    return await svc.canary(stage)

@router.post("/promote")
async def promote(plan: UpgradePlan):
    return await svc.promote()

@router.post("/qshield")
async def qshield(plan: UpgradePlan):
    return await svc.qshield()
