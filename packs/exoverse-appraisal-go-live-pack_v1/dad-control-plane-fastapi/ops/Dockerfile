# Multi-stage slim image
FROM python:3.11-slim AS build
WORKDIR /app
COPY pyproject.toml poetry.lock* ./
RUN pip install --no-cache-dir poetry && poetry config virtualenvs.create false  && poetry install --only main --no-root

FROM python:3.11-slim
ENV PYTHONUNBUFFERED=1     PORT=8080
WORKDIR /app
COPY --from=build /usr/local /usr/local
COPY src/ ./src/
EXPOSE 8080
CMD ["python","-m","src.main"]
