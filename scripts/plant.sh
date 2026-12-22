#!/usr/bin/env bash
# Plants a FAKE random password (not a real credential) and commits it.
set -e
PW=$(LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c 20)
sed -i "1a\\  \"db_url\": \"postgres://finpay_admin:${PW}@db.finpay.internal:5432/payments\"," config/gateway.json
cat config/gateway.json
git commit -am "240529: plant hardcoded password (quality gate demo)"
