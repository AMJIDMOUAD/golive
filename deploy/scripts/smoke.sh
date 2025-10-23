#!/usr/bin/env bash
set -euo pipefail
: "${DAD_BASE_URL:?Set DAD_BASE_URL}"
echo "→ D.A.D. health:"
curl -fsS "$DAD_BASE_URL/_health" | jq . || true
echo "→ Appraise route:"
curl -fsS -X POST "$DAD_BASE_URL/node/appraise" -H "content-type: application/json" -d '{"item_id":"SKU-9X2","type":"software.app","attributes":{"sqft":1200,"bedrooms":3,"bathrooms":2},"tenant_id":"t-001"}' | jq . || true
