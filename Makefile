SHELL := /bin/bash

compose-up:
	make -C deploy compose-up

compose-down:
	make -C deploy compose-down

k8s-apply:
	make -C deploy k8s-apply

upsert:
	bash deploy/scripts/upsert.sh

smoke:
	bash deploy/scripts/smoke.sh
