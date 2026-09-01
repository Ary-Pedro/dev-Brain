#!/usr/bin/env bash
# Sincroniza este clone com o GitHub. Uso: git-autosync.sh [--once|--loop] [segundos]
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:---once}"
INTERVAL="${2:-20}"
BRANCH="${GIT_AUTOSYNC_BRANCH:-main}"
REMOTE="${GIT_AUTOSYNC_REMOTE:-origin}"
LOCK="$ROOT/.git/dev-brain-autosync.lock"

log() { printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*"; }

sync_once() (
  cd "$ROOT" || return 1
  exec 9>"$LOCK"
  flock -n 9 || return 0

  if [ -d .git/rebase-merge ] || [ -d .git/rebase-apply ] || [ -f .git/MERGE_HEAD ]; then
    log "ERRO: merge/rebase pendente; resolva manualmente antes do autosync"
    return 2
  fi

  git add -A || return 1
  if ! git diff --cached --quiet; then
    git commit -m "sync($(hostname)): $(date '+%Y-%m-%d %H:%M:%S')" || return 1
  fi

  if ! git pull --rebase "$REMOTE" "$BRANCH"; then
    log "ERRO: pull --rebase falhou; alterações preservadas para resolução manual"
    return 2
  fi

  if ! git push "$REMOTE" "HEAD:$BRANCH"; then
    log "push concorreu com outro dispositivo; tentando atualizar uma vez"
    git pull --rebase "$REMOTE" "$BRANCH" || return 2
    git push "$REMOTE" "HEAD:$BRANCH" || return 2
  fi
)

case "$MODE" in
  --once) sync_once ;;
  --loop)
    case "$INTERVAL" in ''|*[!0-9]*) echo "intervalo inválido: $INTERVAL" >&2; exit 2 ;; esac
    [ "$INTERVAL" -ge 10 ] || { echo "intervalo mínimo: 10 segundos" >&2; exit 2; }
    log "autosync GitHub iniciado: $ROOT a cada ${INTERVAL}s"
    while true; do
      sync_once || true
      sleep "$INTERVAL"
    done
    ;;
  *) echo "uso: $0 [--once|--loop] [segundos]" >&2; exit 2 ;;
esac
