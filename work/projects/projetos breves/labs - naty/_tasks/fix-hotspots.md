---
pm-task: true
projectId: 3gwdj9jkmtvsjkoa
parentId:
id: naty-fix-hotspots
title: Remover itens de legenda com X + esvaziar ácinos/folicular/cordonal
type: task
status: todo
priority: high
start: 2026-09-11
due: 2026-09-12
progress: 0
assignees: []
tags:
  - labs-naty
subtaskIds: []
dependencies: []
createdAt: 2026-09-11T00:00:00.000Z
updatedAt: 2026-09-11T00:00:00.000Z
customFields:
  project_ref: "[[work/projects/projetos breves/labs - naty/labs - naty]]"
  ai_trigger: none
  ai_action: edit
---

Project: [[labs - naty|labs - naty]]

Fonte: `todo/Foto.pdf` — X nos itens (arquivo `src/data/eic-hotspots.ts`):
- img 6 `epitelio-pavimentoso-simples`: remover "Lúmen revestido" + "Membrana basal" (mantém 1,2,5)
- img 7 `epitelio-cubico-simples`: remover "Lúmen do túbulo" + "Membrana basal" (mantém 1,2,5)
- img 15 `tecido-conjuntivo-frouxo`: remover "Substância fundamental" + "Vaso sanguíneo" + "Célula de defesa" (mantém 1,2)
- img 16 `conjuntivo-denso-modelado`: remover "Espaço entre feixes" + "Direção da tração" (mantém 1,2)
- img 17 `conjuntivo-denso-nao-modelado`: remover "Matriz com pouca célula" + "Vaso no interior do tecido" (mantém 1,2)
- img 18 `musculo-esqueletico`: remover "Endomísio" + "Perimísio" (mantém 1,2,3)
- img 19 `musculo-cardiaco`: remover "Estriação transversal" + "Capilar do interstício" (mantém 1,2,3)
- img 20 `musculo-liso`: remover "Conjuntivo entre feixes" (mantém 1-4)
- img 14 "sem legenda nesses": esvaziar `acino-seroso`, `acino-mucoso`, `acino-seromucoso`, `glandula-folicular`, `glandula-cordonal` → `pontos([])`

Fora de escopo (informado no relatório): reposicionamento de marcadores (imgs 21, 24, 25, 26, 27) — exige coordenada da Naty.
