---
pm-task: true
projectId: "[[labs - naty|labs - naty]]"
parentId:
id: naty-fix-footer-total
title: Remover linha de crédito inteira do footer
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

Fonte: `todo/Foto.pdf` imagem 2 — "Remove isso também por favor" com oval em volta de "Protótipo navegável • EIC — Espaço Interativo de Ciências".

Escopo: `src/components/eic/SiteFooter.tsx:7` — remover o `<span>` de crédito por inteiro (revisão do fix anterior que manteve "EIC — …"). Mantém só os links de navegação.
