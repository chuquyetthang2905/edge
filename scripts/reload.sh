#!/usr/bin/env bash
set -euo pipefail
out=$(docker exec edge-nginx nginx -t 2>&1) || { echo "$out"; exit 1; }
echo "$out"
if echo "$out" | grep -qi "conflicting server name"; then
  echo "✘ Trùng server_name, không reload"; exit 1
fi
docker exec edge-nginx nginx -s reload
echo "✔ Reloaded"
