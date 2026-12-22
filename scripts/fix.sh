#!/usr/bin/env bash
set -e
sed -i '/"db_url"/d' config/gateway.json
cat config/gateway.json
git commit -am "240529: remove hardcoded password (remediation)"
