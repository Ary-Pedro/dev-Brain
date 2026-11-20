---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[05-modos-proprios-noticias-vlogs-coletaneas|P2 — Criar modos de vídeo próprios, sem herdar regras de ficção]]"
id: mb-mode-specific-ui-20260929
title: Construir UI e gates específicos por formato
type: subtask
status: blocked
priority: medium
start: 2026-10-02
due: ""
progress: 25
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
  - "[[05b-modo-noticias-factuais|Projetar modo de notícias factuais]]"
  - "[[05c-modos-vlog-e-coletanea-visual|Projetar modos de vlog e coletânea visual]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T07:50:00-03:00
---

# Construir UI e gates específicos por formato

Project: [[MegaBrain|MegaBrain]]
Parent: [[05-modos-proprios-noticias-vlogs-coletaneas|P2 — Criar modos de vídeo próprios, sem herdar regras de ficção]]

## Resultado esperado

Depois da modelagem, expor ações por modalidade de conteúdo e impedir estados/campos ficcionais irrelevantes de poluir outros fluxos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Cada modo apresenta etapas e formulários pertinentes com loading/erro/vazio/sucesso.
- [ ] Alternar modo não perde conteúdo nem reaproveita aprovações incompatíveis.
- [ ] Fluxos verificados no painel real e por contrato API; não só em protótipo.

## Impedimento — 2026-10-02

Estado real no worktree: `apps/studio/app/historias/page.tsx` fixa `videoFormat` em `short_45s` e filtra somente profiles `narrative_enabled` + capability `narrative`; backend `workers/megabrain/story/group_routes.py` aceita `Literal["short_45s"]`, e `groups.py` anuncia somente esse formato. Não há `content_mode`/versioned registry no schema/API, modelo de recurso nem gate factual, vlog ou coletânea. Renderizar formulários falsos no painel criaria modos sem persistência/validação server-side; não implementei isso.

Subtasks de modelagem foram concluídas, mas documentam contratos alvo, não endpoints runtime. Este item requer primeiro o contrato/registry aditivo em backend e persistência dos modos/versões para então expor formulários e testar no painel com dados reais. Portanto `blocked`, não entregue. Próxima ação: implementação runtime do registry e preservação dos registros narrativos; depois retomar esta task.
