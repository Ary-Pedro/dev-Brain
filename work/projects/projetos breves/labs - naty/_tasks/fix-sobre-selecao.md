---
pm-task: true
projectId: "[[labs - naty|labs - naty]]"
parentId:
id: naty-fix-sobre-selecao
title: Remover bloco "Sobre a seleção" da página de categoria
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

Fonte: `todo/Foto.pdf` imagens 5 ("tirar"), 6 ("Remove"), 7 ("Remove"), 15, 16, 17, 18, 19, 20, 21 — "Sobre a seleção" com X em TODAS as páginas de categoria.

Escopo: `src/routes/categoria.$categoryId.tsx:157-165` — remover o bloco `{slide ? (…Sobre a seleção…Origem/Preparo…) : null}` inteiro. A sidebar mantém SlideTree + Legenda + link "Ver descrição completa".
