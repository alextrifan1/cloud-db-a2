#!/usr/bin/env bash
# Run a SQL file on one database. Usage: scripts/sql.sh mariadb|postgres file.sql
set -euo pipefail
case "${1:?mariadb or postgres}" in
  mariadb)  docker compose exec -T mariadb mariadb -uapp -papp -t football_bt < "${2:?file}" ;;
  postgres) docker compose exec -T postgres psql -U postgres -d target -v ON_ERROR_STOP=1 < "${2:?file}" ;;
  *) echo "unknown database $1" >&2; exit 2 ;;
esac
