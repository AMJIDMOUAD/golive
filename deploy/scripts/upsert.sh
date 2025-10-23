#!/usr/bin/env bash
set -euo pipefail
: "${DAD_BASE_URL:?Set DAD_BASE_URL}"
: "${OIDC:?Set OIDC (admin/ethics token)}"
JSON="application/json"; NDJSON="application/x-ndjson"
curlj(){ curl -fsS -H "authorization: Bearer $OIDC" -H "content-type: $JSON" "$@"; }
curln(){ curl -fsS -H "authorization: Bearer $OIDC" -H "content-type: $NDJSON" "$@"; }

OPS_DIR="./packs/exoverse-appraisal-go-live-pack_v1/appraisal-factory-ai-node_ops_bundle_v1/ops"
[ -d "$OPS_DIR" ] || { echo "❌ $OPS_DIR not found"; exit 1; }

echo "→ Schemas"
for f in "$OPS_DIR"/schemas/*.json; do [ -f "$f" ] && curlj -X POST "$DAD_BASE_URL/api/schemas/upsert" --data-binary @"$f" >/dev/null && echo "✓ $f" || true; done
echo "→ Handshakes"
for f in "$OPS_DIR"/handshakes/*.json; do [ -f "$f" ] && curlj -X POST "$DAD_BASE_URL/api/handshakes/upsert" --data-binary @"$f" >/dev/null && echo "✓ $f" || true; done
echo "→ Routes"
for f in "$OPS_DIR"/routes/*.jsonl; do
  if [ -f "$f" ]; then
    while read -r line; do [ -z "$line" ] && continue; curln -X POST "$DAD_BASE_URL/api/leapq/routes" --data-binary "$line" >/dev/null || true; done < "$f"
    echo "✓ $f"
  fi
done
echo "✅ Done"
