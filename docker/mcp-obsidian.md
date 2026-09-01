---
type: note
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: human
status: active
last_verified: 2026-09-01
token_policy: full
tags: [meta, mcp, obsidian, security, codex]
---

# MCP Obsidian — acesso vivo ao vault

## Decisão atual

Usar **Local REST API with MCP 5.1.0**. O plugin contém servidor MCP nativo e acessa vault, metadados, arquivo ativo e comandos.

Topologia:

```text
Obsidian Windows/UI -> HTTPS 127.0.0.1:27124 -> cópia Windows do vault
Codex no WSL      -> HTTP  127.0.0.1:27126 -> Docker:27123 -> vault canônico WSL
REST Docker       -> HTTPS 127.0.0.1:27125 -> Docker:27124 -> vault canônico WSL
```

Portas `27125` e `27126` são publicadas somente em loopback. `27126` exige bearer token mesmo usando HTTP. Não publicar nenhuma API do vault em `0.0.0.0` no host.

Decisões: [[0004-mcp-obsidian-local-rest-api-2026-09]] · [[0006-obsidian-windows-primario-2026-09]].

## Configuração do plugin Docker

Arquivo runtime, ignorado pelo Git:

```text
.obsidian/plugins/obsidian-local-rest-api/data.json
```

Configuração esperada:

```json
{
  "bindingHost": "0.0.0.0",
  "enableInsecureServer": true,
  "enableSecureServer": true,
  "port": 27124,
  "insecurePort": 27123
}
```

`0.0.0.0` vale dentro do container. Docker restringe ambas as publicações ao `127.0.0.1` do host. O Obsidian gera `apiKey` e certificados. Nunca copiar esses valores para nota, commit, log ou exemplo versionado.

## Cliente Codex

Configuração global esperada em `~/.codex/config.toml`:

```toml
[mcp_servers.obsidianDevBrain]
url = "http://127.0.0.1:27126/mcp/"
bearer_token_env_var = "OBSIDIAN_DEV_BRAIN_API_KEY"
```

O ambiente local carrega `OBSIDIAN_DEV_BRAIN_API_KEY` do `data.json` ignorado pelo Git. O segredo não fica no repositório.

Validar registro:

```bash
codex mcp get obsidianDevBrain
codex mcp list
```

Nova sessão do Codex é necessária após alterar MCP ou variável de ambiente.

## Subir e validar

```bash
cd ~/devSpace/dev-Brain
docker compose -f docker/docker-compose.yml up -d
bash scripts/install-plugins.sh --check
ss -ltnp | grep -E ':(27125|27126)\b'
```

Teste REST autenticado sem imprimir segredo:

```bash
KEY=$(python3 -c 'import json; print(json.load(open(".obsidian/plugins/obsidian-local-rest-api/data.json"))["apiKey"])')
curl -sS -o /dev/null -w '%{http_code}\n' \
  -H "Authorization: Bearer $KEY" \
  http://127.0.0.1:27126/vault/
unset KEY
```

Resultado esperado: HTTP `200`; `27125` e `27126` presos a `127.0.0.1`; requisição sem bearer rejeitada com `401`.

## Primeiro uso no Windows

1. Executar `scripts/install-plugins.sh` apontando para o vault Windows.
2. Abrir o vault pelo Obsidian Windows.
3. Autorizar plugins comunitários.
4. Confirmar **Local REST API with MCP** ativo.
5. Manter HTTPS em `27124` e loopback.
6. Nunca versionar `data.json`.

Relacionado: [[obsidian-plugins]] · [[routing]].
