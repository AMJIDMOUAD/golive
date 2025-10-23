from pydantic import BaseModel
from typing import Optional, Dict, Any

class AppraiseRequest(BaseModel):
    item_id: str
    type: str
    attributes: Dict[str, Any]
    tenant_id: str
    idempotency_key: Optional[str] = None

class AppraiseResponse(BaseModel):
    item_id: str
    valuation_usd: float
    confidence_pct: float
    method: str = "heuristic.v1"
