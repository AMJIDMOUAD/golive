#!/usr/bin/env bash
set -euo pipefail
: "${DAD_BASE_URL:=https://dad.remimediaventures.com}"
: "${OIDC:=<paste-admin-or-ethics-token>}"
JSON="application/json"; NDJSON="application/x-ndjson"
curlj(){ curl -fsS -H "authorization: Bearer $OIDC" -H "content-type: $JSON" "$@"; }
curln(){ curl -fsS -H "authorization: Bearer $OIDC" -H "content-type: $NDJSON" "$@"; }

echo "→ Upserting schemas/handshakes/routes (if present)"
for f in ops/schemas/*.json; do [[ -f "$f" ]] && curlj -X POST "$DAD_BASE_URL/api/schemas/upsert" --data-binary @"$f" >/dev/null && echo "✓ schema: $f" || true; done
for f in ops/handshakes/*.json; do [[ -f "$f" ]] && curlj -X POST "$DAD_BASE_URL/api/handshakes/upsert" --data-binary @"$f" >/dev/null && echo "✓ handshake: $f" || true; done
for f in ops/routes/*.jsonl; do
  if [[ -f "$f" ]]; then
    while read -r line; do [[ -z "$line" ]] && continue; curln -X POST "$DAD_BASE_URL/api/leapq/routes" --data-binary "$line" >/dev/null || true; done < "$f"
    echo "✓ routes: $f"
  fi
done

echo "→ Smoke"
curl -fsS "$DAD_BASE_URL/_health" >/dev/null || true
