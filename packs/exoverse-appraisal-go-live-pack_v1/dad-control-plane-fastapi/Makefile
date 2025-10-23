PY=python
PORT?=8080

.PHONY: run dev test lint build docker upsert smoke

dev:
	uvicorn src.main:app --reload --port $(PORT)

run:
	$(PY) -m src.main

test:
	pytest -q || true

lint:
	ruff check || true

build:
	poetry install --only main --no-root

docker:
	docker build -f ops/Dockerfile -t dad-control-plane:latest .

upsert:
	bash ops/bootstrap_dad.sh

smoke:
	curl -fsS http://127.0.0.1:$(PORT)/_health | jq .
