---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, docker, docker-compose]
keywords: [docker-compose, volumes, modulenotfounderror, bind-mount, novo-pacote]
aliases: [docker-compose-new-package-volume-missing]
---
# Docker Compose: `ModuleNotFoundError` ao adicionar pacote Python novo que outro serviço deveria importar

**Contexto:** repo com múltiplos serviços em `docker-compose.yml` (ex.: `api`, `worker`) que compartilham código via bind mount (não via rebuild de imagem). Adiciona-se um diretório novo no repo (ex.: `workflows/`) pensando que outro serviço já vai enxergá-lo.

**Sintoma:** `ModuleNotFoundError: No module named 'workflows'` ao importar de dentro de um serviço que existia antes do diretório novo — mesmo o diretório existindo no host e o serviço tendo montagens de outros diretórios.

**Causa:** cada bind mount em `volumes:` é explícito por serviço. Criar uma pasta nova no host não faz ela aparecer dentro do container automaticamente — só as pastas já listadas em `volumes:` daquele serviço específico são montadas.

**Solução:** adicionar a entrada explícita no serviço que precisa (`- ./workflows:/app/workflows:ro`) e recriar o container (`docker compose up -d <service>` já pega o novo mount; não precisa rebuild de imagem se for bind mount).

**Evitar futuro:** ao criar um diretório novo no repo que um serviço via bind-mount precisa importar, checar IMEDIATAMENTE a lista `volumes:` desse serviço no compose antes de testar — não assumir que "está no repo" = "está montado no container".

**Visto em:** [[daily/2026-07-19]] · projeto MegaBrain, `docker-compose.yml` (serviço `api`)
