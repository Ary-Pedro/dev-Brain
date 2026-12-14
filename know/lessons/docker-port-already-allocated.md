---
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
confidence: high
last_verified: 2026-06-19
token_policy: full
tags: [lesson, docker]
keywords: [docker, compose, porta, port-allocated, conflito]
aliases: [docker-port-already-allocated]
---

# docker: Bind for 0.0.0.0:PORT failed: port is already allocated

## Contexto

Ao subir um container (ex. via `docker compose up`), ele falha porque a porta do host que ele tenta mapear já está em uso por outra aplicação.

## Sintoma

```
driver failed programming external connectivity ... Bind for 0.0.0.0:3001 failed: port is already allocated
```

## Causa

Outra aplicação já está usando a porta do host. No mapeamento `HOST:CONTAINER` do compose, a porta do lado HOST está ocupada.

## Solução

1. Descobrir quem ocupa a porta:

```bash
docker ps --format "{{.Names}} {{.Ports}}" | grep PORTA
ss -ltnp | grep PORTA
```

2. Remapear a porta HOST no compose, mantendo a do container. Ex.:

```yaml
ports:
  - "3838:3000"   # troca só o lado HOST; container continua em 3000
```

## Evitar futuro

- Verificar portas livres antes de definir o mapeamento (`ss -ltnp`).
- Padronizar/documentar quais portas HOST cada serviço usa para não colidir.

## Visto em: [[daily/2026-06-19]]

Ex.: o frontend do mailerweb ocupava a porta 3001.

## Exemplo adicional — porta configurada por ambiente

Quando o Compose já parametriza a porta publicada, primeiro identifique o listener local (em Windows, `Get-NetTCPConnection -State Listen`) e escolha outra porta livre. Altere somente a variável no `.env` local ignorado, valide a composição com o mesmo projeto/arquivos e confira o binding renderizado antes de iniciar. Preserve a porta interna do container e limite o publish a loopback quando o serviço for local.

Exemplo confirmado no projeto `megabrain-collector-vagas` em 2026-12-10: relay WSL ocupava `127.0.0.1:8021` e `:8090`; trocar somente `.env` para API 8022/dashboard 8091 liberou o rebuild sem parar o relay. Evidência em `daily/2026-12-10`.