---
pm-task: true
projectId: 3gwdj9jkmtvsjkoa
parentId:
id: naty-verify-e2e
title: E2E — todas as fotos do todo presentes + amplitudes 4x-100x por lâmina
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
dependencies:
  - naty-fix-header
  - naty-fix-footer
  - naty-fix-mag4x
  - naty-fix-lovable
createdAt: 2026-09-11T00:00:00.000Z
updatedAt: 2026-09-11T00:00:00.000Z
customFields:
  project_ref: "[[work/projects/projetos breves/labs - naty/labs - naty]]"
  ai_trigger: none
  ai_action: verify
---

Project: [[labs - naty|labs - naty]]

Verificar:
1. `todo/` tem 215 fotos (Tecidos + Sistemas). Conferir slugs em `src/assets/laminas/` (110) + `src/assets/sistemas/` (104) + mapas `src/data/lamina-images.ts` + `src/data/sistema-images.ts`.
2. Cada lâmina de tecidos/sistemas abre em sessão com seletor 4x/10x/40x/100x. Exceções legítimas herdadas do acervo: sangue só 4x/10x; eosinófilo/linfócito/monócito/neutrófilo só 40x/100x (idem no todo).
3. Build `bun run build` ou `npm run build` passa; `npx tsc --noEmit` sem erro nos arquivos tocados; conferir visualmente `/`, `/explorar`, `/categoria/*`, `/lamina/*`.
4. Pontos do PDF cumpridos: header sem subtítulo, footer sem "Protótipo navegável", objetiva inicial 4x, sem badge/meta Lovable.
