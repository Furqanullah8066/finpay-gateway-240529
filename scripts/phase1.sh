#!/usr/bin/env bash
# Phase 1: run ONCE from the project root:  bash scripts/phase1.sh
set -e
[ -d .git ] && { echo ".git already exists - Phase 1 was already run."; exit 1; }
pause(){ read -rp ">>> Take screenshot $1, then press Enter..." _ || true; echo; }
run(){ echo "\$ $*"; "$@"; }
mkdir -p config
write(){ printf '{\n  "service": "finpay-gateway-240529",\n  "endpoints": ["/api/v1/pay", "/api/v1/refund"],\n  "connection": %s\n}\n' "$1" > config/gateway.json; }

run git init
run git symbolic-ref HEAD refs/heads/main
run git config user.name "Furqan Ullah (240529)"
git config user.email >/dev/null || git config user.email "240529@students.invalid"
write '{"timeout_ms": 3000}'
run git add config/gateway.json .gitignore .gitattributes
run git commit -m "Initial gateway setup" -m "Roll No: 240529"

run git checkout -b feature/auth-patch
write '{"timeout_ms": 3000, "mock_auth_key": "MOCK_KEY_240529_NOT_REAL"}'
run git commit -am "240529: add mock authentication key"

run git checkout main
write '{"timeout_ms": 8000}'
run git commit -am "240529: increase request timeout"

echo '$ git merge feature/auth-patch'
git merge feature/auth-patch || true
run git status
run cat config/gateway.json
pause "p1_conflict"

echo "Now edit config/gateway.json in another window. Keep BOTH changes:"
echo '  "connection": {"timeout_ms": 8000, "mock_auth_key": "MOCK_KEY_240529_NOT_REAL"}'
echo "Remove the <<<<<<<, ======= and >>>>>>> lines, save, then press Enter."
read -r _ || true
if grep -qE '^(<<<<<<<|=======|>>>>>>>)' config/gateway.json; then
  echo "Conflict markers still present. Fix them, then run: git add config/gateway.json && git commit"
  exit 1
fi
run cat config/gateway.json
run git add config/gateway.json
run git commit -m "240529: resolve merge conflict in gateway.json"
run git log --oneline --graph --all
pause "p1_resolved"

LOST=$(git rev-parse HEAD)
run git reset --hard HEAD~1
run git log --oneline -3
run git reflog
pause "p1_reflog"
echo "Lost commit found in reflog: $LOST"
run git reset --hard "$LOST"
run git log --oneline --graph --all
run git status
pause "p1_recovered"

run git add -A
run git commit -m "240529: add IaC, pipeline and chaos scripts"
