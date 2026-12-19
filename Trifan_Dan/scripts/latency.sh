#!/usr/bin/env bash
# Propagation delay: one row per second for 20 seconds on DBMS1, measured on DBMS2.
# The probe rows are deleted at the end, so the verification matches again.
set -euo pipefail
CONNECT="${CONNECT_URL:-http://localhost:8083}"
SINK="${SINK_NAME:-sink-postgres-target}"
src() { docker compose exec -T mariadb mariadb -uapp -papp football_bt -e "$1" </dev/null; }
tgt() { docker compose exec -T postgres psql -U postgres -d target -Atc "$1" </dev/null; }
wait_rows() {  # wait until DBMS2 has $1 probe rows
  for _ in $(seq 1 120); do
    [ "$(tgt 'SELECT count(*) FROM latency_probe')" = "$1" ] && return 0
    sleep 1
  done
  echo "timeout: DBMS2 does not have $1 probe rows, see make status" >&2; exit 1
}

src "CREATE TABLE IF NOT EXISTS latency_probe (id INT PRIMARY KEY, sent DATETIME(6) NOT NULL); DELETE FROM latency_probe;"
wait_rows 0

# Warm-up row: it creates the topic. A running sink finds new topics only at its
# next metadata refresh (minutes), which would spoil the measurement; a restart
# makes it look at once.
src "INSERT INTO latency_probe VALUES (0, UTC_TIMESTAMP(6));"
sleep 5
curl -fsS -X POST "$CONNECT/connectors/$SINK/restart?includeTasks=true" >/dev/null
wait_rows 1
src "DELETE FROM latency_probe;"
wait_rows 0

echo "inserting 20 rows, one per second ..."
for i in $(seq 1 20); do
  src "INSERT INTO latency_probe VALUES ($i, UTC_TIMESTAMP(6));"
  sleep 1
done
wait_rows 20
docker compose exec -T postgres psql -U postgres -d target < queries/latency_postgres.sql

src "DELETE FROM latency_probe;"
wait_rows 0
echo "probe rows deleted on both sides"
