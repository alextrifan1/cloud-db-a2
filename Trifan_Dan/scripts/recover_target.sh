#!/usr/bin/env bash
# Test 4: start PostgreSQL again and measure how long the replica needs to catch up.
set -euo pipefail
CONNECT="${CONNECT_URL:-http://localhost:8083}"; SINK="${SINK_NAME:-sink-postgres-target}"
Q="SELECT COUNT(*) FROM tx_registry"
src() { docker compose exec -T mariadb mariadb -uapp -papp football_bt -Ne "$Q" </dev/null; }
tgt() { docker compose exec -T postgres psql -U postgres -d target -Atc "$Q" </dev/null 2>/dev/null || echo down; }
state() { curl -fsS "$CONNECT/connectors/$SINK/status" | python3 -c 'import json,sys; t=json.load(sys.stdin)["tasks"]; print(t[0]["state"] if t else "NO_TASK")'; }
say() { echo "$(date '+%T')  $*"; }
WANT=$(src)
say "source has $WANT transactions, sink task is $(state)"
docker compose start postgres >/dev/null 2>&1
T0=$(date +%s%N); say "postgres started"
until [ "$(tgt)" != "down" ]; do sleep 0.5; done
say "postgres accepts connections, target has $(tgt) transactions"
for _ in $(seq 1 240); do
  if [ "$(tgt)" = "$WANT" ]; then
    say "caught up after $(( ($(date +%s%N) - T0) / 1000000 )) ms"; exit 0
  fi
  if [ "$(state)" = "FAILED" ]; then
    say "sink task is FAILED, restarting it"
    curl -fsS -X POST "$CONNECT/connectors/$SINK/restart?includeTasks=true&onlyFailed=true" >/dev/null
    sleep 2
  fi
  sleep 0.5
done
say "not caught up: target has $(tgt) of $WANT"; exit 1
