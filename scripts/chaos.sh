#!/usr/bin/env bash
C=finpay-service-240529
pause(){ read -rp ">>> Take screenshot $1, then press Enter..." _ || true; }
state(){ docker inspect -f 'Status={{.State.Status}} RestartCount={{.RestartCount}} Policy={{.HostConfig.RestartPolicy.Name}}' $C; }

echo "== Steady state"; curl -i http://localhost:8082; state; pause p4_steady

echo "== Exam step: docker kill (Docker treats this as a manual stop)"
docker kill $C; sleep 12; state; pause p4_dockerkill
docker start $C; sleep 12

echo "== Real crash: SIGKILL the container's main process from the host PID namespace"
PID=$(docker inspect -f '{{.State.Pid}}' $C)
START=$(date +%s)
docker run --rm --privileged --pid=host alpine kill -9 "$PID"
sleep 1
until curl -sf -o /dev/null http://localhost:8082; do sleep 1; done
echo "Recovery time: <= $(( $(date +%s) - START )) seconds (includes helper container startup)"
state
docker inspect -f '{{json .State}}' $C
pause p4_recovered
