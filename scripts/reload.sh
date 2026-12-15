#!/usr/bin/env bash
set -euo pipefail
docker exec edge-nginx nginx -t
docker exec edge-nginx nginx -s reload
echo "✔ Reloaded"
