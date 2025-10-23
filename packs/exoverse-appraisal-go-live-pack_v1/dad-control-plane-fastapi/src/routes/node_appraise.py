from fastapi import APIRouter
from src.schemas.appraisal import AppraiseRequest, AppraiseResponse
from src.services.appraisal_service import appraise

router = APIRouter()

@router.post("/appraise", response_model=AppraiseResponse)
async def do_appraise(req: AppraiseRequest):
    return await appraise(req)
