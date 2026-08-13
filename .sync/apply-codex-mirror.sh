#!/bin/bash
# apply-codex-mirror.sh
# Rode no SEU terminal (fora do sandbox) para aplicar skills/docs no .codex
set -euo pipefail

MIRROR="$HOME/devSpace/dev-Brain/codex-mirror"
CODEX="$HOME/.codex"

echo "🔄 Aplicando mirror Antigravity → .codex"
echo ""

# Skills novas
echo "📦 Skills..."
for skill_dir in "$MIRROR/skills"/*/; do
  skill_name=$(basename "$skill_dir")
  dest="$CODEX/skills/$skill_name"
  if [ ! -d "$dest" ]; then
    cp -r "$skill_dir" "$dest"
    echo "  ✅ nova: $skill_name"
  else
    echo "  ⏭️  já existe: $skill_name"
  fi
done

# Docs/agents
echo ""
echo "📦 Docs..."
mkdir -p "$CODEX/docs/agents"
cp -f "$MIRROR/docs/agents/keyword-routing.md" "$CODEX/docs/agents/keyword-routing.md"
echo "  ✅ keyword-routing.md"

# Manifesto de paridade
cp -f "$MIRROR/ANTIGRAVITY-PARITY.md" "$CODEX/ANTIGRAVITY-PARITY.md"
echo "  ✅ ANTIGRAVITY-PARITY.md"

echo ""
echo "🎯 Concluído! Skills no .codex:"
ls "$CODEX/skills/" | column
