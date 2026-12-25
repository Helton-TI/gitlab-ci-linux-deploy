#!/usr/bin/env bash
set -euo pipefail
: "${DEPLOY_HOST:?}" "${DEPLOY_USER:?}"
DEPLOY_PATH="${DEPLOY_PATH:-/var/www/app-demo}"
ssh "$DEPLOY_USER@$DEPLOY_HOST" "test -d '${DEPLOY_PATH}.bak' && rm -rf '$DEPLOY_PATH' && mv '${DEPLOY_PATH}.bak' '$DEPLOY_PATH'"
echo "Rollback concluído."
