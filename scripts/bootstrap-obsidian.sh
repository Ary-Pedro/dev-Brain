#!/usr/bin/env bash
# Prepara um clone novo para Obsidian + GitHub sync.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
[ -d .git ] || { echo "ERRO: execute dentro de um clone Git" >&2; exit 1; }
REMOTE=$(git remote get-url origin 2>/dev/null || true)
case "$REMOTE" in
  *github.com/Ary-Pedro/dev-Brain.git) ;;
  *) echo "AVISO: origin diferente do GitHub canônico: ${REMOTE:-ausente}" >&2 ;;
esac

git config user.name "${GIT_USER_NAME:-Pedro Cézar}"
git config user.email "${GIT_USER_EMAIL:-pedro.souza@mailerweb.com.br}"
bash scripts/install-plugins.sh "$ROOT"

echo
printf '%s\n' 'Clone preparado.'
printf '%s\n' 'Desktop: abra/reinicie o Obsidian; o plugin Git fará pull/commit/push automático.'
if command -v systemctl >/dev/null 2>&1 && [ "$(uname -s)" = Linux ]; then
  printf '%s\n' 'WSL/Linux sem Obsidian: bash scripts/install-git-autosync-service.sh'
fi
