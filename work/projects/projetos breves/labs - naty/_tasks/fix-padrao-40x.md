---
pm-task: true
projectId: "[[labs - naty|labs - naty]]"
parentId:
id: naty-fix-padrao-40x
title: Padronizar legenda só a partir de 40x (tecidos + sistemas + esfregaço)
type: task
status: done
priority: high
start: 2026-09-11
due: 2026-09-12
progress: 100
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

Fonte: `todo/Foto.pdf` img 5 ("colocar legenda só a partir de 40x") + img 29 ("só para 40x e 100x", decisão do Pedro: elevar esfregaço).

Aplicado:
- `src/data/eic-hotspots.ts`: todos `, 4]`/`, 10]` → `, 40]` + default `?? 10` → `?? 40` (56 explícitos + resto via default; zero não-40 restantes).
- `src/data/eic-slides-sistemas.ts`: todos `, 4)`/`, 10)` → `, 40)` + default `= 10` → `= 40` (75 refs 40x; zero não-40).
- `esfregaco-sanguineo`: 6 itens → 40x (leucócitos já eram 40x).

Verificado no render: página do cúbico exibe 3× "Visível a partir de 40x"; zero "10x/4x".
