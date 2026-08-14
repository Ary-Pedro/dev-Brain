#!/usr/bin/env bash
# install-plugins.sh — restaura os binários dos plugins Obsidian após clone.
# Os main.js/styles.css são gitignored (3º-party, pesados); este script os baixa
# da release oficial p/ cada id ATIVO em .obsidian/community-plugins.json.
#
# Uso: bash scripts/install-plugins.sh
# Depois: reabra o vault no Obsidian.

set -uo pipefail
OBS="$(cd "$(dirname "$0")/.." && pwd)/.obsidian"
PLUGINS="$OBS/plugins"

# id -> owner/repo vem do catálogo scripts/plugins.tsv (fonte única, também usada
# pelo add-plugin.sh). Para adicionar um plugin novo NÃO edite este script:
#   bash scripts/add-plugin.sh owner/repo
declare -A REPO=()
CATALOG="$(dirname "$0")/plugins.tsv"
while IFS=$'\t' read -r id repo; do
  [ -z "${id:-}" ] && continue
  case "$id" in \#*) continue ;; esac
  REPO["$id"]="$repo"
done < "$CATALOG"

# lê ids ativos do community-plugins.json (fallback: todos do REPO)
mapfile -t ACTIVE < <(grep -oE '"[a-z0-9-]+"' "$OBS/community-plugins.json" 2>/dev/null | tr -d '"')
[ "${#ACTIVE[@]}" -eq 0 ] && ACTIVE=("${!REPO[@]}")

for id in "${ACTIVE[@]}"; do
  repo="${REPO[$id]:-}"
  [ -z "$repo" ] && { echo "SKIP $id (sem repo mapeado)"; continue; }
  dest="$PLUGINS/$id"; mkdir -p "$dest"
  echo "-- $id ($repo) --"
  for f in manifest.json main.js styles.css; do
    if curl -fsSL "https://github.com/$repo/releases/latest/download/$f" -o "$dest/$f"; then
      # Rede/proxy/redirect pode entregar 200 com corpo de erro ("Not Found",
      # página HTML de login). O Obsidian executa isso como JS e o plugin quebra
      # com SyntaxError. Valida o conteúdo, não só o status HTTP.
      sz=$(wc -c < "$dest/$f")
      if [ "$f" = "main.js" ] && { [ "$sz" -lt 1024 ] || head -c 1 "$dest/$f" | grep -q '<'; }; then
        echo "   FALHA $f (corpo invalido, $sz bytes — nao e JS)"
        rm -f "$dest/$f"
        continue
      fi
      echo "   ok $f ($sz bytes)"
    else
      [ "$f" = "styles.css" ] || echo "   FALHA $f"
      rm -f "$dest/$f" 2>/dev/null
    fi
  done
  # manifest.id tem que bater com o nome da pasta, senao o Obsidian nao carrega
  mid=$(grep -oE '"id"[[:space:]]*:[[:space:]]*"[^"]+"' "$dest/manifest.json" 2>/dev/null | head -1 | grep -oE '"[^"]+"$' | tr -d '"')
  [ -n "$mid" ] && [ "$mid" != "$id" ] && echo "   AVISO: manifest.id='$mid' != pasta '$id' — renomeie a pasta p/ '$mid'"
done
echo "Pronto. Reabra o vault no Obsidian (pode pedir 'trust author')."
