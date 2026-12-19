#!/usr/bin/env bash
# Last change events of a topic, payload only. Stops by itself.
# Usage: scripts/events.sh a1.football_bt.coach 3
#        scripts/events.sh a1_connect_offsets 3
set -euo pipefail
TOPIC="${1:?topic}"; N="${2:-3}"
{ docker compose exec -T kafka /kafka/bin/kafka-console-consumer.sh \
    --bootstrap-server kafka:9092 --topic "$TOPIC" --from-beginning --timeout-ms 8000 \
    --property print.key=true --property key.separator=' => ' </dev/null 2>/dev/null || true; } |
python3 -c '
import sys, json
lines = [l.rstrip("\n") for l in sys.stdin if " => " in l][-int(sys.argv[1]):]
for l in lines:
    k, v = l.split(" => ", 1)
    try: k = json.dumps(json.loads(k)["payload"])
    except Exception: pass
    try: p = json.loads(v)["payload"]
    except Exception:
        print("key", k, "value", v, "\n"); continue
    print("key", k, "op", p["op"], "ts_ms", p["source"]["ts_ms"])
    print("  before", json.dumps(p["before"]))
    print("  after ", json.dumps(p["after"]), "\n")' "$N"
