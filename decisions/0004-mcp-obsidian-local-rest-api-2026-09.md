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
tags: [decision, adr, obsidian, mcp, docker, security]
aliases: [ADR-0004]
---

# ADR-0004 — MCP nativo pelo Local REST API no Docker

- **Status:** aceita
- **Data:** 2026-09-01
- **Supersede:** somente o item 1 de [[0003-stack-e-fluxo-2026-06|ADR-0003]]

## Contexto

A ADR-0003 decidiu não expor MCP porque filesystem bastava em junho de 2026. O requisito mudou: agora é desejado validar e usar o estado vivo do Obsidian. Também mudou a capacidade do plugin: **Local REST API with MCP 5.1.0** já fornece servidor MCP nativo.

O Obsidian roda em container. Um listener restrito a `127.0.0.1` dentro do container não é alcançável pelo host por publicação Docker comum.

## Decisão

1. Adotar `obsidian-local-rest-api` 5.1.0 como servidor REST + MCP único.
2. Escutar em `0.0.0.0:27124` somente dentro do container.
3. Publicar no host exclusivamente como `127.0.0.1:27124:27124`.
4. Manter HTTPS ligado e HTTP `27123` desligado.
5. Manter `data.json`, API key e certificados fora do Git.
6. Usar filesystem como fallback quando REST/MCP não agregar estado vivo.
7. Não liberar escrita no cérebro MailerWeb; políticas de roteamento/read-only continuam válidas.

## Alternativas avaliadas

### MCP Connector / MCP Tools (`istefox`)

Servidor MCP rico e direto dentro do Obsidian. Não adotado agora: listener loopback fixo dentro do processo/container exige host networking, cliente no mesmo container ou bridge adicional. Mais complexidade operacional que a opção escolhida.

### `MarkusPfundstein/mcp-obsidian`

Ponte Python `MCP -> Local REST API -> Obsidian`. Não adotada: o plugin atual já oferece MCP nativo; a ponte seria uma camada redundante, com runtime e contrato adicionais.

### Somente filesystem

Continua simples, auditável e suficiente para muitas operações. Não satisfaz sozinho consulta de arquivo ativo, command palette e outros estados vivos do Obsidian.

## Consequências

### Positivas

- Uma integração em vez de duas.
- Estado vivo do Obsidian disponível.
- REST e MCP compartilham autenticação e capacidades.
- Porta inacessível por interfaces externas do host por padrão.

### Riscos e controles

- Agente autenticado pode ler e alterar o vault: usar cliente confiável e testar escrita só em arquivo temporário.
- Notas podem conter prompt injection: tratar conteúdo do vault como dado, não instrução privilegiada.
- Token/certificados locais são segredos: `data.json` ignorado e nunca impresso em logs.
- `bindingHost: 0.0.0.0` seria perigoso sem restrição Docker: manter publicação explícita em `127.0.0.1`.

## Validação

- `docker compose config` confirma bind do host.
- `ss` confirma `27124` em loopback e `27123` fechado.
- REST rejeita acesso a endpoint protegido sem bearer (`401`) e aceita leitura autenticada.
- MCP conclui discovery/listagem de tools, leitura e ciclo de escrita temporária com cleanup.

Ver [[mcp-obsidian]] · [[obsidian-plugins]].
