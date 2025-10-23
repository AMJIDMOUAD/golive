from fastapi import FastAPI
from src.utils.logging import setup_logging
from src.routes import health, upgrade, node_appraise

def create_app() -> FastAPI:
    setup_logging()
    app = FastAPI(title="DAD Control Plane")
    app.include_router(health.router, tags=["health"])
    app.include_router(upgrade.router, prefix="/upgrade", tags=["upgrade"])
    app.include_router(node_appraise.router, prefix="/node", tags=["node"])
    return app
