---
pm-task: true
projectId: "[[labs - naty|labs - naty]]"
parentId:
id: naty-verify-e2e
title: E2E — todas as fotos do todo presentes + amplitudes 4x-100x por lâmina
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
dependencies:
  - '[[fix-header-remove-eic-subtitle|Remover subtítulo "EIC • Ciência interativa" do header]]'
  - '[[fix-footer-remove-prototipo|Remover "Protótipo navegável" do footer]]'
  - "[[fix-default-magnification-4x|Objetiva inicial sempre 4x (nunca entrar direto em 40x)]]"
  - "[[fix-lovable-meta-cleanup|Limpar resíduos Lovable (meta tags + badge)]]"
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
