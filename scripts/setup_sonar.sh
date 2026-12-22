#!/usr/bin/env bash
# Usage: SONAR_TOKEN=xxxx bash scripts/setup_sonar.sh
# Creates the project and a gate that fails on ANY open issue (overall code).
: "${SONAR_TOKEN:?Set SONAR_TOKEN to an admin user token}"
api(){ curl -sS -u "$SONAR_TOKEN:" -X POST "http://localhost:9000/api/$1" "${@:2}"; echo; }
api projects/create -d project=FinPay_240529 -d name=FinPay_240529
api qualitygates/create -d name=gate-240529
api qualitygates/create_condition -d gateName=gate-240529 -d metric=violations -d op=GT -d error=0
api qualitygates/select -d gateName=gate-240529 -d projectKey=FinPay_240529
