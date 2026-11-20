---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[06-reconciliacao-global-e-renders-legados|P2 — Reconciliar histórias paginadas e proteger artefatos legados]]"
id: mb-human-merge-preserve-refs-20260929
title: Permitir fusão/importação humana com histórico
type: subtask
status: done
priority: medium
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - acervo
  - integridade
  - legado
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[06a-localizar-duplicatas-entre-paginas|Localizar possíveis histórias repetidas entre páginas]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T06:44:00-03:00
---

# Permitir fusão/importação humana com histórico

Project: [[MegaBrain|MegaBrain]]
Parent: [[06-reconciliacao-global-e-renders-legados|P2 — Reconciliar histórias paginadas e proteger artefatos legados]]

## Resultado esperado

Importar referências de um grupo a outro, deduplicar apenas IDs idênticos e preservar versões/seleções/referências.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Operação exige confirmação e mostra impacto antes de salvar.
- [x] Histórico registra material adicionado/removido e permite corrigir operação sem apagar história fonte.
- [x] Uma mesma fonte usada em sucessivas lacunas não gera relação artificial 1:1 com vídeo.


## Auditoria de implementação atual — 2026-10-02

- O fluxo importa IDs por duas requisições separadas (attach e select), sem confirmação explícita do impacto; operação idempotente por PK, mas pode ficar parcialmente anexada se a seleção falhar.
- `DELETE /materials/{id}` na verdade desmarca `selected`, não remove vínculo; não existe log histórico de anexar/desmarcar. Texto UI hoje promete “removida da base ativa”, mas não explica que volta como candidata.
- Para cumprir histórico reversível, é necessária migration aditiva e mudança no contrato/API/UI. Não tocar material real sem migration compatível/reversível.


## Implementação e validação — 2026-10-02

- Migration aditiva `20261002_01_story_group_material_events`: guarda IDs e eventos, nunca texto-fonte; vínculos antigos não recebem histórico inventado.
- Importação consolidada em uma transação, com validação no Collector e na história de origem, deduplicação por ID exato, limite de seleção e confirmação literal `true`. Origem/Collector ficam intactos.
- UI mostra impacto, exige confirmação, permite reativar vínculo existente e expõe histórico paginado. O DELETE segue sendo desativação, não apagamento.
- Evidência: API real aceitou importação controlada e a auditoria retornou o evento; depois foram removidos apenas o vínculo/evento de teste e restaurados `synopsis_stale`/`updated_at` conforme backup. Estado final: 2 histórias, 13 vínculos, 0 eventos de teste.
- Verificações: suíte backend `42 passed, 2 warnings`; unit Studio `4 passed`; TypeScript sem erros; AST Python, `git diff --check`, `make docs-check`; migration aplicada, checksum íntegro, sem pendentes/drift; API pronta e Collector categories HTTP 200; confirmação falsa HTTP 422; histórico real vazio após limpeza.
- Ruff não instalado no container; `compileall` bloqueado porque filesystem da imagem é read-only; AST parse validou sintaxe sem gravar artefatos.
