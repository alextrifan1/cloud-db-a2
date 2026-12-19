# Thin wrappers over docker compose and the helper scripts.
SHELL := /bin/bash
FILE ?= timeline/03_timeline.sql

.PHONY: up down reset logs status topics register-source register-sink counts replay verify tools

up:              ## start both databases, Kafka, Connect and wait until Connect is healthy
	docker compose up -d
	@echo "waiting for Kafka Connect ..."; until curl -fs http://localhost:8083/connectors >/dev/null; do sleep 3; done; echo "ready"

down:            ## stop everything, keep data volumes
	docker compose down

reset:           ## stop everything and DELETE all data (fresh start)
	docker compose down -v

logs:            ## follow Connect logs
	docker compose logs -f connect

status:          ## connector and task status
	scripts/status.sh

topics:          ## list Kafka topics
	scripts/topics.sh

register-source: ## DBMS1 -> Kafka
	scripts/register.sh connectors/source.json

register-sink:   ## Kafka -> DBMS2
	scripts/register.sh connectors/sink.json

counts:          ## row count of every source table
	@docker compose exec -T mariadb mariadb -uapp -papp -t football_bt < evidence/count_rows.sql

replay:          ## replay the timeline into DBMS1
	scripts/replay.sh $(FILE)

verify:          ## compare every table: counts + row hashes
	scripts/verify.sh

tools:           ## start Adminer on http://localhost:8080
	docker compose --profile tools up -d adminer
