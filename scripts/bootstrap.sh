#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p certs logs certbot-www ../sites
docker compose up -d --wait
docker exec edge-nginx nginx -t
echo "✔ Edge đã chạy. Tiếp theo: clone từng site vào ../sites/<slug>"
