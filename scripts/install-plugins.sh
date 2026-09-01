#!/usr/bin/env bash
# install-plugins.sh — instala/valida binários dos plugins comunitários ativos.
#
# Os binários de terceiros (main.js/styles.css) são ignorados pelo Git. Depois de
# clone/pull, execute este script apontando para o vault que o Obsidian realmente abre.
#
# Uso:
#   bash scripts/install-plugins.sh
#   bash scripts/install-plugins.sh '/mnt/c/Users/.../Documents/.../dev-Brain'
#   bash scripts/install-plugins.sh --check '/mnt/c/Users/.../dev-Brain'

set -uo pipefail

MODE=install
if [ "${1:-}" = "--check" ]; then
  MODE=check
  shift
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
VAULT_ROOT="${1:-${OBSIDIAN_VAULT:-$REPO_ROOT}}"
OBS="$VAULT_ROOT/.obsidian"
PLUGINS="$OBS/plugins"
CATALOG="$SCRIPT_DIR/plugins.tsv"

fail() { echo "ERRO: $*" >&2; exit 1; }
[ -d "$VAULT_ROOT" ] || fail "vault não existe: $VAULT_ROOT"
[ -f "$OBS/community-plugins.json" ] || fail "community-plugins.json ausente em $OBS"
[ -f "$CATALOG" ] || fail "catálogo ausente: $CATALOG"
mkdir -p "$PLUGINS"

declare -A REPO=()
while IFS=$'\t' read -r id repo; do
  [ -z "${id:-}" ] && continue
  case "$id" in \#*) continue ;; esac
  REPO["$id"]="$repo"
done < "$CATALOG"

mapfile -t ACTIVE < <(python3 - "$OBS/community-plugins.json" <<'PY'
import json, sys
with open(sys.argv[1], encoding="utf-8-sig") as f:
    data = json.load(f)
if not isinstance(data, list) or not all(isinstance(x, str) for x in data):
    raise SystemExit("community-plugins.json deve ser uma lista de IDs")
print("\n".join(data))
PY
) || fail "community-plugins.json inválido"
[ "${#ACTIVE[@]}" -gt 0 ] || fail "nenhum plugin ativo"

valid_manifest() {
  python3 - "$1" "$2" <<'PY' >/dev/null 2>&1
import json, sys
path, expected = sys.argv[1:]
with open(path, encoding="utf-8-sig") as f:
    data = json.load(f)
assert data.get("id") == expected
assert isinstance(data.get("version"), str) and data["version"]
assert isinstance(data.get("name"), str) and data["name"]
PY
}

valid_main() {
  local file="$1" size first
  [ -f "$file" ] || return 1
  size=$(wc -c < "$file")
  [ "$size" -ge 1024 ] || return 1
  first=$(head -c 64 "$file" | tr '[:upper:]' '[:lower:]')
  case "$first" in *'<!doctype html'*|*'<html'*|*'not found'*) return 1 ;; esac
  return 0
}

download_asset() {
  local url="$1" target="$2" kind="$3" id="$4" tmp
  tmp=$(mktemp "$target.download.XXXXXX") || return 1
  if ! curl --retry 3 --retry-delay 1 --connect-timeout 15 -fsSL "$url" -o "$tmp"; then
    rm -f "$tmp"
    return 1
  fi
  case "$kind" in
    manifest)
      valid_manifest "$tmp" "$id" || { rm -f "$tmp"; return 1; }
      # Releases podem vir com CRLF/trailing whitespace. Evita sujar o Git quando
      # o JSON é semanticamente igual; normaliza somente atualização real.
      if [ -f "$target" ] && python3 - "$tmp" "$target" <<'PY' >/dev/null 2>&1
import json, sys
with open(sys.argv[1], encoding="utf-8-sig") as a, open(sys.argv[2], encoding="utf-8-sig") as b:
    raise SystemExit(json.load(a) != json.load(b))
PY
      then
        rm -f "$tmp"
        return 0
      fi
      python3 - "$tmp" <<'PY'
import json, pathlib, sys
p = pathlib.Path(sys.argv[1])
data = json.loads(p.read_text(encoding="utf-8-sig"))
p.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
PY
      ;;
    main) valid_main "$tmp" || { rm -f "$tmp"; return 1; } ;;
    styles) [ -s "$tmp" ] || { rm -f "$tmp"; return 1; } ;;
  esac
  mv -f "$tmp" "$target"
}

errors=0
installed=0
preserved=0
styles_missing=0

echo "Vault: $VAULT_ROOT"
echo "Modo: $MODE | plugins ativos: ${#ACTIVE[@]}"

for id in "${ACTIVE[@]}"; do
  repo="${REPO[$id]:-}"
  dest="$PLUGINS/$id"
  mkdir -p "$dest"

  if [ -z "$repo" ]; then
    echo "FALHA $id: sem repositório em scripts/plugins.tsv"
    errors=$((errors + 1))
    continue
  fi

  if [ "$MODE" = install ]; then
    base="https://github.com/$repo/releases/latest/download"
    echo "-- $id ($repo)"

    if download_asset "$base/manifest.json" "$dest/manifest.json" manifest "$id"; then
      echo "   instalado manifest.json"
    elif valid_manifest "$dest/manifest.json" "$id"; then
      echo "   preservado manifest.json existente"
      preserved=$((preserved + 1))
    else
      echo "   FALHA manifest.json"
    fi

    if download_asset "$base/main.js" "$dest/main.js" main "$id"; then
      echo "   instalado main.js ($(wc -c < "$dest/main.js") bytes)"
      installed=$((installed + 1))
    elif valid_main "$dest/main.js"; then
      echo "   preservado main.js existente ($(wc -c < "$dest/main.js") bytes)"
      preserved=$((preserved + 1))
    else
      echo "   FALHA main.js"
    fi

    if download_asset "$base/styles.css" "$dest/styles.css" styles "$id"; then
      echo "   instalado styles.css"
    else
      # styles.css é opcional no contrato de plugins do Obsidian.
      [ -s "$dest/styles.css" ] || { rm -f "$dest/styles.css"; styles_missing=$((styles_missing + 1)); }
    fi
  fi

  plugin_bad=0
  valid_manifest "$dest/manifest.json" "$id" || { echo "FALHA $id: manifest ausente/inválido ou ID divergente"; plugin_bad=1; }
  valid_main "$dest/main.js" || { echo "FALHA $id: main.js ausente/inválido"; plugin_bad=1; }
  errors=$((errors + plugin_bad))
done

echo
echo "Resultado: ativos=${#ACTIVE[@]} instalados=$installed preservados=$preserved css_opcional_ausente=$styles_missing erros=$errors"
if [ "$errors" -ne 0 ]; then
  echo "Plugins incompletos. Corrija as falhas antes de reabrir o Obsidian." >&2
  exit 1
fi

echo "OK: todos os plugins ativos têm manifest.json e main.js válidos."
if [ "$MODE" = install ]; then
  echo "Feche e reabra o Obsidian para recarregar os plugins."
fi
exit 0
