#!/usr/bin/env bash
# Replay a timeline file against the MariaDB source while Debezium is capturing.
# The whole file runs in one session: @sim_now and @tx_id are session variables.
# Usage: scripts/replay.sh timeline/03_timeline.sql
set -euo pipefail
FILE="${1:?usage: replay.sh <timeline.sql>}"
docker compose exec -T mariadb mariadb -uapp -papp football_bt < "$FILE"
echo "replayed $FILE"
