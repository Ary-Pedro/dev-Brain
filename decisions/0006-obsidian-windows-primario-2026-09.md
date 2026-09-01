---
type: decision
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: human
status: active
confidence: high
last_verified: 2026-09-01
token_policy: full
tags: [decision, obsidian, windows, docker, mcp, codex]
---

# ADR-0006 — Obsidian Windows para UI e Docker para IA no WSL

## Contexto

O vault aberto pelo aplicativo desktop está em `C:\Users\PedroCézarSilvadeSou\Documents\bloco de notas\dev-Brain`. O Obsidian Docker publicava `27124` no Windows e impedia o Local REST API do aplicativo desktop de iniciar.

Além disso, `main.js` e `styles.css` são ignorados pelo Git. Um `git pull` levava manifests e configurações para a cópia Windows, mas não instalava os executáveis dos plugins.

O serviço HTTPS do aplicativo Windows escuta em loopback do Windows e não é alcançável de forma confiável pelo Codex executado no WSL2. O Docker acessa diretamente o repositório canônico no WSL.

## Decisão

1. Obsidian Windows é a interface primária e usa `https://127.0.0.1:27124` para REST/MCP de clientes Windows.
2. Obsidian Docker acessa o vault canônico no WSL e publica HTTPS em `https://127.0.0.1:27125`.
3. Codex no WSL usa MCP em `http://127.0.0.1:27126/mcp/`, encaminhado ao `27123` interno do container.
4. A exceção HTTP é aceita somente porque a publicação fica em `127.0.0.1` e exige bearer token. Nunca publicar `27126` em `0.0.0.0`.
5. `scripts/install-plugins.sh` aceita o caminho do vault real e valida todos os plugins ativos.
6. Instalação é atômica: download inválido não apaga uma versão funcional existente.
7. `data.json` do Local REST API continua local e ignorado pelo Git.

## Operação

```bash
bash scripts/install-plugins.sh '/mnt/c/Users/PedroCézarSilvadeSou/Documents/bloco de notas/dev-Brain'
bash scripts/install-plugins.sh --check '/mnt/c/Users/PedroCézarSilvadeSou/Documents/bloco de notas/dev-Brain'
docker compose -f docker/docker-compose.yml up -d
codex mcp list
```

Após instalar plugins, fechar e reabrir o Obsidian Windows.
