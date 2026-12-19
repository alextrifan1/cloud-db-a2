#!/usr/bin/env bash
# Status of every connector and task; prints the first error line if any.
set -euo pipefail
CONNECT="${CONNECT_URL:-http://localhost:8083}"
for c in $(curl -fsS "$CONNECT/connectors" | python3 -c "import json,sys; print(' '.join(json.load(sys.stdin)))"); do
  curl -fsS "$CONNECT/connectors/$c/status" | python3 -c '
import json,sys
s=json.load(sys.stdin)
line="%-32s connector=%s" % (s["name"], s["connector"]["state"])
for t in s["tasks"]:
    line+="  task%s=%s" % (t["id"], t["state"])
    if t["state"]=="FAILED": line+="\n    "+(t.get("trace","").splitlines() or ["(no trace)"])[0]
print(line)'
done
