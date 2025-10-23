async def snapshot_and_verify() -> dict:
    return {"step":"snapshot_and_verify","status":"ok"}

async def canary(stage: int) -> dict:
    assert stage in (10,50,100)
    return {"step":"canary","stage":stage,"status":"ok"}

async def promote() -> dict:
    return {"step":"promote","status":"ok"}

async def qshield() -> dict:
    return {"step":"qshield","active": True}
