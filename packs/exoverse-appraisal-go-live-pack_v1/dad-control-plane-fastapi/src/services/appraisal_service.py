from src.schemas.appraisal import AppraiseRequest, AppraiseResponse

async def appraise(req: AppraiseRequest) -> AppraiseResponse:
    attrs = req.attributes or {}
    size = float(attrs.get("sqft", 1000))
    bedrooms = float(attrs.get("bedrooms", 2))
    baths = float(attrs.get("bathrooms", 1))
    base = 225.0 * size
    adjust = bedrooms * 15000 + baths * 10000
    arv = round(base + adjust, 2)
    return AppraiseResponse(item_id=req.item_id, valuation_usd=arv, confidence_pct=0.72)
