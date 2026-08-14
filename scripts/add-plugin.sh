#!/usr/bin/env bash
# add-plugin.sh — instala um plugin do Obsidian a partir do repositório GitHub.
#
#   bash scripts/add-plugin.sh mdelobelle/metadatamenu     # instala e ativa
#   bash scripts/add-plugin.sh --list                      # o que já está no vault
#
# Resolve o id direto do manifest da release, cria a pasta com o nome certo,
# valida que o main.js baixado é código de verdade e registra em plugins.tsv
# para o install-plugins.sh conseguir restaurar tudo depois de um clone.
#
# Exige o Obsidian FECHADO: ele reescreve os JSON de .obsidian/ a partir da
# memória e desfaz qualquer edição feita com o app aberto.
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OBS="$ROOT/.obsidian"
PLUGINS="$OBS/plugins"
CATALOG="$ROOT/scripts/plugins.tsv"
CP="$OBS/community-plugins.json"

listar() {
  echo "Plugins instalados no vault:"
  for d in "$PLUGINS"/*/; do
    [ -d "$d" ] || continue
    id=$(basename "$d")
    ver=$(grep -oE '"version"[[:space:]]*:[[:space:]]*"[^"]+"' "$d/manifest.json" 2>/dev/null | grep -oE '"[^"]+"$' | tr -d '"')
    repo=$(awk -F'\t' -v i="$id" '$1==i{print $2}' "$CATALOG" 2>/dev/null)
    on=$(grep -c "\"$id\"" "$CP" 2>/dev/null)
    printf "  %-26s v%-10s %-38s %s\n" "$id" "${ver:-?}" "${repo:-(fora do catalogo)}" \
      "$([ "${on:-0}" -gt 0 ] && echo ativo || echo DESATIVADO)"
  done
}

[ "${1:-}" = "--list" ] && { listar; exit 0; }

if [ $# -ne 1 ]; then
  echo "uso: bash scripts/add-plugin.sh <owner/repo>"
  echo "     bash scripts/add-plugin.sh --list"
  exit 2
fi
REPO="$1"

# grep -c e nao -q: -q fecha o pipe cedo, o produtor morre de SIGPIPE e sob
# pipefail a condicao vira falsa — guard que nao guarda nada.
RUNNING=$(tasklist.exe 2>/dev/null | grep -ci obsidian || true)
if [ "${RUNNING:-0}" -gt 0 ]; then
  echo "ABORTADO: Obsidian aberto ($RUNNING processos). Feche e rode de novo."
  exit 1
fi

TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
BASE="https://github.com/$REPO/releases/latest/download"

echo "-- $REPO --"
if ! curl -fsSL --max-time 60 "$BASE/manifest.json" -o "$TMP/manifest.json"; then
  echo "FALHA: sem release publicada em $REPO (confira owner/repo)"
  exit 1
fi

ID=$(grep -oE '"id"[[:space:]]*:[[:space:]]*"[^"]+"' "$TMP/manifest.json" | head -1 | grep -oE '"[^"]+"$' | tr -d '"')
NOME=$(grep -oE '"name"[[:space:]]*:[[:space:]]*"[^"]+"' "$TMP/manifest.json" | head -1 | grep -oE '"[^"]+"$' | tr -d '"')
[ -z "$ID" ] && { echo "FALHA: manifest sem campo id"; exit 1; }
echo "   id=$ID  nome=$NOME"

if ! curl -fsSL --max-time 120 "$BASE/main.js" -o "$TMP/main.js"; then
  echo "FALHA: release sem main.js"
  exit 1
fi
# Proxy/redirect devolve 200 com corpo de erro ("Not Found", HTML de login).
# O Obsidian executa isso como JS e o plugin quebra com SyntaxError.
SZ=$(wc -c < "$TMP/main.js")
if [ "$SZ" -lt 1024 ] || head -c 1 "$TMP/main.js" | grep -q '<'; then
  echo "FALHA: main.js invalido ($SZ bytes, nao parece JS) — nada foi instalado"
  exit 1
fi

DEST="$PLUGINS/$ID"
mkdir -p "$DEST"
cp "$TMP/manifest.json" "$TMP/main.js" "$DEST/"
curl -fsSL --max-time 60 "$BASE/styles.css" -o "$DEST/styles.css" 2>/dev/null || rm -f "$DEST/styles.css"
echo "   instalado em .obsidian/plugins/$ID ($SZ bytes)"

grep -qE "^$ID	" "$CATALOG" 2>/dev/null || printf '%s\t%s\n' "$ID" "$REPO" >> "$CATALOG"

python3 - "$CP" "$ID" <<'PY'
import json, sys
path, pid = sys.argv[1], sys.argv[2]
ativos = json.load(open(path, encoding="utf-8"))
if pid in ativos:
    print("   ja estava ativo em community-plugins.json")
else:
    ativos.append(pid)
    json.dump(ativos, open(path, "w", encoding="utf-8"), indent=2, ensure_ascii=False)
    print("   ativado em community-plugins.json")
PY

echo
echo "Pronto. Abra o Obsidian — pode pedir para confiar no autor."
