---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[05-modos-proprios-noticias-vlogs-coletaneas|P2 — Criar modos de vídeo próprios, sem herdar regras de ficção]]"
id: mb-vlog-collection-modes-20260929
title: Projetar modos de vlog e coletânea visual
type: subtask
status: done
priority: medium
start: 2026-10-02
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - formatos
  - produto
  - ux
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[05a-modelar-modos-e-subtopicos-de-projeto|Modelar modos e subtópicos de projeto]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T07:25:00-03:00
---

# Projetar modos de vlog e coletânea visual

Project: [[MegaBrain|MegaBrain]]
Parent: [[05-modos-proprios-noticias-vlogs-coletaneas|P2 — Criar modos de vídeo próprios, sem herdar regras de ficção]]

## Resultado esperado

Definir experiências distintas para vlog narrado/apresentado e coletânea de imagens/clipes, com ou sem fala, sem impor arco ficcional ou elenco quando ausente.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Vlog define apresentação, sequência, tomadas/planos, narração e encerramento conforme escolha.
- [x] Coletânea define critérios de seleção/ordenação, transição, áudio e unidade editorial sem sinopse ficcional forçada.
- [x] Usuário entende se assets serão enviados, gerados ou só montados e qual etapa falta.

## Entrega — 2026-10-02

Especificação em `docs/vlog-and-visual-compilation-modes.md`, ligada pelo README.

- Vlog modela presença/captura, segmentos, on-camera, voiceover, b-roll, tela, ambiente, talking points e fechamento; falas, música e elenco ficcional são opcionais.
- Coletânea modela critério de seleção, ordem, timeline/edit-plan, duração/transição/crop, legenda e modo de áudio; não exige sinopse ficcional.
- Origem de asset distingue upload, geração explícita, biblioteca de projeto e captura. Referências do Collector são IDs teóricos e nunca entram na timeline como mídia automaticamente.
- Especificação liga factualidade como gate explícito quando houver alegações atuais e relata os estados que a UI deve comunicar sobre assets faltantes.
- Auditoria do `docs/story-groups-api.md`: composer atual compõe imagens já carregadas por plano, movimento simples, áudio aprovado e QC; não gera imagens/clipes automaticamente nem sintetiza atuação/lip-sync. Vlog/coletânea não são runtime entregue.

## Review

1. **Vlog com apresentação/sequência/tomadas/narração/encerramento configuráveis — atendido no contrato.**
2. **Coletânea com seleção/ordem/transição/áudio/unidade editorial sem sinopse ficcional — atendido no contrato.**
3. **Etapa e origem de assets explicadas — atendido.** `upload`, `generate`, `project_library`, `capture` e estados de montagem/QC visíveis; ação geradora exige escolha/consentimento.

Validação: `git diff --check`; links locais README→spec conferidos; contraste com o escopo presente em `docs/story-groups-api.md`. Nenhum teste de montagem simulado e nenhum render chamado; esta subtask entrega design. Teste real de vlog/montagem e MP4 fica no bloco de produção audiovisual.
