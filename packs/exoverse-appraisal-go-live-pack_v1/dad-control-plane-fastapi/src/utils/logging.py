import logging, json, sys, time
from src.utils.config import settings

class JsonFormatter(logging.Formatter):
    def format(self, record):
        base = {"lvl": record.levelname, "msg": record.getMessage(), "ts": int(time.time()*1000), "logger": record.name}
        return json.dumps(base)

def setup_logging():
    handler = logging.StreamHandler(sys.stdout)
    handler.setFormatter(JsonFormatter())
    root = logging.getLogger()
    root.handlers.clear()
    root.addHandler(handler)
    root.setLevel(getattr(logging, settings.LOG_LEVEL.upper(), logging.INFO))
