---
pm-task: true
projectId: "[[labs - naty|labs - naty]]"
parentId:
id: naty-fix-mag4x
title: Objetiva inicial sempre 4x (nunca entrar direto em 40x)
type: task
status: done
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

Fonte: `todo/Foto.pdf` imagem 4 — "indo direto para 40x, é pro primeiro ser sempre 4X".

Escopo:
- `src/routes/categoria.$categoryId.tsx:45` — `useState<Magnification>(10)` → `useState<Magnification>(4)`; `selectSlide` não deve pular para `recommendedMagnification`.
- `src/routes/lamina.$slideId.tsx:34-36` — inicial `recommendedMagnification ?? 40` → `4`.
- Garantir seletor com 4 botões 4x/10x/40x/100x (já existe via `MAGNIFICATIONS` em `src/data/eic-content.ts:35` + `MicroscopeStage.tsx:227`).
