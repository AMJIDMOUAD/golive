PY=python
PORT?=8080
.PHONY: dev run upsert smoke docker

dev:
	uvicorn src.main:app --reload --port $(PORT) || true

run:
	$(PY) -m src.main || true

upsert:
	bash ops/bootstrap_dad.sh || true

smoke:
	curl -fsS http://127.0.0.1:$(PORT)/_health | jq . || true
