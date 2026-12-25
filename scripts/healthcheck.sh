#!/usr/bin/env bash
set -euo pipefail
URL="${1:?uso: healthcheck.sh <url>}"
code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 10 "$URL")
echo "$URL -> HTTP $code"
[ "$code" = "200" ]
