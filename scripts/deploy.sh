#!/usr/bin/env bash
set -euo pipefail
: "${DEPLOY_HOST:?defina DEPLOY_HOST}" "${DEPLOY_USER:?defina DEPLOY_USER}"
DEPLOY_PATH="${DEPLOY_PATH:-/var/www/app-demo}"
ssh "$DEPLOY_USER@$DEPLOY_HOST" "mkdir -p '$DEPLOY_PATH' && cp -a '$DEPLOY_PATH' '${DEPLOY_PATH}.bak' 2>/dev/null || true"
rsync -az --delete app/ "$DEPLOY_USER@$DEPLOY_HOST:$DEPLOY_PATH/"
echo "Deploy concluído em $DEPLOY_HOST:$DEPLOY_PATH"
