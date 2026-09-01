---
token_policy: summary-first
type: moc
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: human
source: human
status: active
last_verified: 2026-09-01
tags: [meta, docker, readme]
---
# dev-Brain · Obsidian no Docker

Roda o Obsidian (desktop) dentro de container, acessível pelo **browser** (KasmVNC). Pra visualizar o vault `dev-Brain` — graph view, links, tags.

## Subir

```bash
cd ~/devSpace/dev-Brain/docker
docker compose up -d
```

Primeira vez baixa a imagem `lscr.io/linuxserver/obsidian` (~1.5 GB).

## Acessar

- http://localhost:3838  (ou https://localhost:3839) — interface gráfica
- https://127.0.0.1:27125/ — REST/HTTPS do Docker; o app Windows usa `27124`
- http://127.0.0.1:27126/mcp/ — MCP autenticado para Codex no WSL
- No WSL2: o `localhost` do Windows alcança a porta. Se não, use o IP do WSL: `hostname -I`.

## Abrir o vault (1ª vez)

Na UI do Obsidian → **Open folder as vault** → navegue até **`/config/dev-Brain`** → Open.
Depois: **Graph view** (ícone de grafo / `Ctrl+G`) — nós coloridos por domínio (know / map / mailerweb / meta).

Ative os plugins comunitários. O plugin **Local REST API with MCP** gera a API key e certificados no primeiro carregamento. Veja [[mcp-obsidian]].

> Plugin de grafo nativo já vem. As cores estão em `dev-Brain/.obsidian/graph.json`.

## Comandos

```bash
docker compose logs -f          # ver logs
docker compose stop             # parar (mantém estado)
docker compose down             # remover container (volume obsidian_config fica)
docker compose down -v          # remover tudo, inclusive settings do Obsidian
```

## Notas

- O vault é **bind-mount read-write**: edições no Obsidian gravam direto em `~/devSpace/dev-Brain`.
- `obsidian_config` (named volume) guarda só o estado/UI do Obsidian, não o vault.
- MCP/REST: portas internas `27124` (HTTPS) e `27123` (HTTP) são publicadas como `127.0.0.1:27125` e `127.0.0.1:27126`.
- HTTP `27126` existe para o cliente MCP no WSL, exige bearer token e nunca deve sair do loopback. API key e certificados não entram no Git.
- Grafo de **código** (graphify) é outra coisa: `dev-Brain/graph/*/GRAPH_REPORT.md` + `graph.json` (ver `graph/README.md`).
