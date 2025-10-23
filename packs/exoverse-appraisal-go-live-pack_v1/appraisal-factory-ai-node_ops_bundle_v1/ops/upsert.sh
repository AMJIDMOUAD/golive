#!/usr/bin/env bash
set -euo pipefail
export DAD_BASE_URL="${DAD_BASE_URL:-https://dad.remimediaventures.com}"
export OIDC="${OIDC:-<paste-admin-or-ethics-token>}"
JSON="application/json"
NDJSON="application/x-ndjson"
curlj() { curl -fsS -H "authorization: Bearer $OIDC" -H "content-type: $JSON" "$@"; }
curln() { curl -fsS -H "authorization: Bearer $OIDC" -H "content-type: $NDJSON" "$@"; }

echo "🧩 Upserting schema..."
curlj -X POST "$DAD_BASE_URL/api/schemas/upsert" --data-binary @ops/schemas/appraisal.node.request.v1.json && echo "✓ schema"

echo "🤝 Upserting handshake..."
curlj -X POST "$DAD_BASE_URL/api/handshakes/upsert" --data-binary @ops/handshakes/xoverse.node.appraisal.factoryai.v1.json && echo "✓ handshake"

echo "🔗 Upserting routes..."
while read -r line; do
  curln -X POST "$DAD_BASE_URL/api/leapq/routes" --data-binary "$line" >/dev/null
done < ops/routes/appraisal_node.jsonl
# Also push event sweep routes if present
if [[ -f ops/routes/appraisal_event_sweep.jsonl ]]; then
  while read -r line; do
    curln -X POST "$DAD_BASE_URL/api/leapq/routes" --data-binary "$line" >/dev/null
  done < ops/routes/appraisal_event_sweep.jsonl
fi
echo "✓ routes"

echo "🧠 Smoke test..."
curl -fsS "$DAD_BASE_URL/_health/appraisal-node" | jq . || echo "⚠️ health skipped"
