---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId:
id: mb-video-modes-20260929
title: P2 — Criar modos de vídeo próprios, sem herdar regras de ficção
type: task
status: blocked
priority: medium
start: ""
due: ""
progress: 75
assignees:
  - "[[pedro cezar]]"
tags:
  - formatos
  - produto
  - ux
  - backlog-2026-09-29
subtaskIds:
  - "[[05a-modelar-modos-e-subtopicos-de-projeto|Modelar modos e subtópicos de projeto]]"
  - "[[05b-modo-noticias-factuais|Projetar modo de notícias factuais]]"
  - "[[05c-modos-vlog-e-coletanea-visual|Projetar modos de vlog e coletânea visual]]"
  - "[[05d-ui-e-gates-por-formato|Construir UI e gates específicos por formato]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T07:50:01-03:00
---

# P2 — Criar modos de vídeo próprios, sem herdar regras de ficção

Project: [[MegaBrain|MegaBrain]]

## Resultado esperado

Desacoplar `/historias` narrativa original (`short_45s`) dos demais formatos. Criar contratos e fluxos orgânicos para notícia, vlog e coletânea visual; projetos/subtópicos mantêm conteúdos em “bolhas” adequadas.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Subtasks

- [ ] [[05a-modelar-modos-e-subtopicos-de-projeto|Modelar modos e subtópicos de projeto]]
- [ ] [[05b-modo-noticias-factuais|Projetar modo de notícias factuais]]
- [ ] [[05c-modos-vlog-e-coletanea-visual|Projetar modos de vlog e coletânea visual]]
- [ ] [[05d-ui-e-gates-por-formato|Construir UI e gates específicos por formato]]


## Status — 2026-10-02

05a (contracts), 05b (news design) e 05c (vlog/visual compilation design) estão done. 05d está blocked: os modos não existem no backend/schema e `/historias` aceita somente `short_45s`; não expor UI sem API/gates reais. Parent permanece blocked até implementação runtime aditiva dos modos e fluxo UI real.
