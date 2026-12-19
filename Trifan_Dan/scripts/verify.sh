#!/usr/bin/env bash
# Run verify.py in a detached container, then print and save its output.
# Attaching to the container (docker compose run) hung in our WSL terminals.
# Usage: scripts/verify.sh [output file]
set -euo pipefail
mkdir -p evidence
OUT="${1:-evidence/verify_$(date +%Y%m%d_%H%M%S).txt}"
NAME=a1-verify-bg
docker rm -f $NAME >/dev/null 2>&1 || true
docker compose --profile tools run -d --name $NAME verify sh -c \
  "pip install --quiet --no-cache-dir 'mysql-connector-python==9.3.0' 'psycopg[binary]==3.2.9' 2>/dev/null && python verify.py" \
  </dev/null >/dev/null 2>&1
for _ in $(seq 1 120); do
  [ "$(docker inspect -f '{{.State.Running}}' $NAME)" = "false" ] && break
  sleep 1
done
CODE=$(docker inspect -f '{{.State.ExitCode}}' $NAME)
{ date '+%F %T'; docker logs $NAME 2>&1; } | tr -d '\r' | tee "$OUT"
docker rm -f $NAME >/dev/null
exit "$CODE"
