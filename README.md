# GitLab CI — Deploy em Servidor Linux

Pipeline de CI/CD com GitLab CI que valida, publica e verifica uma aplicação web em servidor Linux, com rollback.

## Etapas
1. **validate** — confere os arquivos da aplicação e a sintaxe dos scripts.
2. **deploy** (branch `main`) — backup da versão anterior e publicação via SSH/rsync.
3. **verify** — healthcheck HTTP; a pipeline falha se a aplicação não responder 200.

## Variáveis (GitLab CI/CD)
| Variável | Descrição |
|---|---|
| `DEPLOY_HOST` | Servidor Linux de destino |
| `DEPLOY_USER` | Usuário SSH de deploy |
| `DEPLOY_PATH` | Pasta de publicação (padrão `/var/www/app-demo`) |
| `APP_URL` | URL pública para o healthcheck |

## Rollback
`bash scripts/rollback.sh` restaura o backup da versão anterior.

## Tecnologias
GitLab CI, Git, Shell Script, SSH, rsync, Linux.
