# Exoverse Appraisal — COMPLETE Go-Live ZIP

This single ZIP contains **everything**:
- Full go-live pack with ops bundle and control-plane
- Docker Compose + Kubernetes manifests
- Env templates and upsert/smoke scripts
- Step-by-step runbook for Fiverr

## Quick start
```bash
unzip exoverse-appraisal-complete-go-live_v1.zip
cd exoverse-appraisal-complete-go-live_v1

# Choose Compose or K8s
# Compose
#   1) edit env/*.env
make -C deploy compose-up

# K8s
#   1) edit deploy/k8s/* images/env
make -C deploy k8s-apply

# Upsert into D.A.D.
export DAD_BASE_URL="https://dad.remimediaventures.com"
export OIDC="<short-lived admin or ethics token>"
bash deploy/scripts/upsert.sh

# Smoke
bash deploy/scripts/smoke.sh
```
