---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, remotion, docker, nextjs]
keywords: [remotion, docker, tsconfig, no-react, zod, browser-ensure, render]
aliases: [remotion-docker-tsconfig-noreact]
---
# Remotion em Docker: build falha sem tsconfig.json, runtime quebra com `remotion/no-react`

**Contexto:** empacotar um projeto Remotion (composição React p/ vídeo) num container Docker próprio para renderizar server-side (`npx remotion render`/`browser ensure`).

**Sintoma:**
- Build: `RUN npx remotion browser ensure` falha com "Could not find a tsconfig.json file", mesmo o projeto tendo `package.json`/`remotion.config.ts` válidos.
- Runtime: `import { z } from "remotion/no-react"` num componente com `Composition schema={...}` causa falha de render pouco clara (erro truncado nos logs, sem stack útil).

**Causa:** o CLI do Remotion exige `tsconfig.json` na raiz do projeto pra várias operações (inclusive `browser ensure`), independente de o projeto "ser" TypeScript de fato. O import `remotion/no-react` (usado pra Zod schema funcionar fora de contexto React) tem comportamento frágil em builds Docker/CPU-only (ex. renderer `swangle`).

**Solução:**
1. Sempre incluir `tsconfig.json` no pacote Remotion, mesmo mínimo, e copiá-lo no Dockerfile ANTES de rodar qualquer comando `remotion` (`COPY remotion.config.ts tsconfig.json ./`).
2. Se runtime quebrar com schema Zod, remover `episodeSchema`/`z.object` do componente e do `<Composition>` — usar tipos TS puros (`React.FC<{ prop: Tipo }>`) sem validação de schema. Perde validação em troca de renderizar.

**Evitar futuro:** ao criar um pacote Remotion novo pra rodar em container: (a) `tsconfig.json` primeiro, (b) evitar `remotion/no-react`/Zod schema em builds server-side CPU-only até confirmar que renderiza limpo — adicionar depois só se necessário.

**Visto em:** [[daily/2026-07-19]] · projeto MegaBrain, `workers/timeline-remotion/`
