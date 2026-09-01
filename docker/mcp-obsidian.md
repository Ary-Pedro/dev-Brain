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
tags: [meta, mcp, obsidian, security]
---

# MCP Obsidian — acesso vivo ao vault

## Decisão atual

Usar **Local REST API with MCP 5.1.0**. O plugin já contém servidor MCP nativo e acessa estado vivo do Obsidian: vault, metadados, arquivo ativo e comandos.

Não adicionar outra ponte agora:

- `MarkusPfundstein/mcp-obsidian`: depende do mesmo REST API e adiciona processo Python intermediário.
- `istefox/obsidian-mcp-connector`: servidor completo, mas escuta apenas em loopback dentro do processo do Obsidian; no Docker atual, o host não alcança esse listener sem rede/bridge adicional.
- Filesystem local: continua fallback simples quando estado vivo do app não for necessário.

Decisão: [[0004-mcp-obsidian-local-rest-api-2026-09]].

## Arquitetura

```text
Cliente MCP no host
  -> HTTPS https://127.0.0.1:27124/mcp/
  -> publicação Docker 127.0.0.1:27124:27124
  -> listener 0.0.0.0:27124 dentro do container
  -> plugin Local REST API with MCP
  -> vault /config/dev-Brain
```

`0.0.0.0` vale somente dentro do namespace do container. A publicação Docker fica presa ao loopback do host. Não publicar como `27124:27124`.

## Configuração do plugin

Arquivo runtime, ignorado pelo Git:

```text
.obsidian/plugins/obsidian-local-rest-api/data.json
```

Configuração esperada:

```json
{
  "bindingHost": "0.0.0.0",
  "enableInsecureServer": false,
  "enableSecureServer": true,
  "port": 27124,
  "insecurePort": 27123
}
```

O Obsidian gera `apiKey` e certificados no primeiro carregamento do plugin. Nunca copiar esses valores para nota, commit, log ou exemplo versionado.

## Cliente MCP

Endpoint:

```text
https://127.0.0.1:27124/mcp/
```

Autenticação:

```text
Authorization: Bearer <segredo local>
```

Exemplo conceitual — o cliente deve resolver o token por variável/secret store, sem valor literal no repositório:

```json
{
  "mcpServers": {
    "obsidian": {
      "type": "http",
      "url": "https://127.0.0.1:27124/mcp/",
      "headers": {
        "Authorization": "Bearer ${OBSIDIAN_API_KEY}"
      }
    }
  }
}
```

O certificado é emitido por CA local do plugin. Preferir confiar nessa CA no cliente/OS. Não habilitar HTTP `27123` apenas para contornar TLS.

## Subir e validar

```bash
cd ~/devSpace/dev-Brain
docker compose -f docker/docker-compose.yml up -d
curl -k -i https://127.0.0.1:27124/
ss -ltnp | grep -E ':(27124|27123)\b'
```

Resultado seguro esperado:

- `27124` publicado em `127.0.0.1`, não em `0.0.0.0` no host;
- `27123` fechado;
- requisição a endpoint protegido sem bearer token rejeitada com `401`;
- cliente autenticado lista tools e consegue ler `Home.md`;
- teste de escrita usa nota temporária e remove a nota ao final.

## Primeiro uso

1. Abrir `http://127.0.0.1:3838`.
2. Abrir `/config/dev-Brain` como vault.
3. Autorizar plugins comunitários.
4. Confirmar **Local REST API with MCP** ativo.
5. Conferir HTTPS ligado, HTTP desligado e bind interno `0.0.0.0`.
6. Restringir o arquivo runtime: `chmod 600 .obsidian/plugins/obsidian-local-rest-api/data.json`.
7. Copiar API key somente para o secret store/configuração local do cliente.

Relacionado: [[obsidian-plugins]] · [[routing]].
