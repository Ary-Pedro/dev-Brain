---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, nextjs, docker]
keywords: [nextjs, standalone, docker, rebuild, stale-build, hot-reload, output-standalone]
aliases: [nextjs-standalone-docker-rebuild-required]
---
# Next.js `output: standalone` em Docker: editar código não muda o que está rodando

**Contexto:** app Next.js com `output: "standalone"` no `next.config`, empacotado em container Docker via multi-stage build (build stage roda `next build`, stage final só copia `.next/standalone` + `.next/static`).

**Sintoma:** edita um componente/página, mas o container já rodando continua servindo o comportamento antigo — nenhum erro, só parece que a mudança "não pegou".

**Causa:** build standalone é produção, sem hot-reload; o container roda a imagem construída ANTES da edição. Trocar o arquivo fonte no host não afeta o processo Node já rodando dentro do container.

**Solução:** `docker compose build <service>` (rebuild da imagem) + `docker compose up -d <service>` (recreate do container) — e depois VERIFICAR de fato (curl/grep no HTML servido), não assumir que recriar bastou.

**Evitar futuro:** toda vez que editar um app Next.js que roda como container standalone (não em `next dev`), tratar rebuild+recreate como parte da própria edição, não como passo opcional — e confirmar via request real antes de reportar a mudança como "feita".

**Visto em:** [[daily/2026-07-19]] · projeto MegaBrain, `apps/studio` (serviço `studio-next`)
