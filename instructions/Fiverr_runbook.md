# Fiverr Runbook — Exoverse Appraisal Go-Live

## Inputs from client
- DAD_BASE_URL (e.g., https://dad.remimediaventures.com)
- OIDC short-lived token with ops.admin or ethics.officer
- Container images (or permission to build locally)
- DNS/Ingress/TLS requirements

## Steps
1) Unzip and `cd exoverse-appraisal-complete-go-live_v1`.
2) Choose **Compose** (local/VM) or **K8s** (prod). Edit env/manifests.
3) Bring services up (`make -C deploy compose-up` or `make -C deploy k8s-apply`).
4) Run upserts: `export DAD_BASE_URL=... OIDC=... && bash deploy/scripts/upsert.sh`.
5) Smoke test: `bash deploy/scripts/smoke.sh`.
6) If canary fails, use rollback endpoint via D.A.D. (client can provide admin command).

Success = `/_health` OK, `/node/appraise` returns valuation JSON, events (if enabled) trigger appraise automatically.
