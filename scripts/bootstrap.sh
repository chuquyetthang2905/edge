#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

mkdir -p certs logs ../sites
docker compose up -d
docker exec edge-nginx nginx -t
echo "✔ Edge đã chạy. Tiếp theo: clone từng site vào ../sites/<slug>"
