#!/usr/bin/env bash
# Instala o autosync GitHub deste clone como serviço systemd do usuário (WSL/Linux).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
UNIT_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"
UNIT="$UNIT_DIR/dev-brain-git-autosync.service"
mkdir -p "$UNIT_DIR"
cat > "$UNIT" <<UNIT
[Unit]
Description=dev-Brain GitHub autosync
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
WorkingDirectory=$ROOT
ExecStart=$ROOT/scripts/git-autosync.sh --loop 20
Restart=always
RestartSec=10

[Install]
WantedBy=default.target
UNIT
systemctl --user daemon-reload
systemctl --user enable --now dev-brain-git-autosync.service
systemctl --user --no-pager --full status dev-brain-git-autosync.service | sed -n '1,16p'
