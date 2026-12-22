#!/usr/bin/env bash
# Phase 2.2 - run from project root after the first successful terraform apply
cd terraform
pause(){ read -rp ">>> Take screenshot $1, then press Enter..." _ || true; }
docker rm -f finpay-service-240529
docker run -d --name finpay-blocker-240529 -p 8085:80 nginx:alpine
terraform apply -auto-approve 2>&1 | tee ../docs/collision.log
pause p2_collision
terraform state list
terraform refresh
docker ps -a --filter publish=8085
pause p2_state
sed -i 's/default = 8085/default = 8086/' main.tf
docker rm -f finpay-service-240529 2>/dev/null
terraform apply -auto-approve
docker ps --filter name=240529
curl -i http://localhost:8086
pause p2_fixed
