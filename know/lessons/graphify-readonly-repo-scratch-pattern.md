---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, graphify, devops]
keywords: [graphify, read-only, repo empresa, graphify-out, scratch-dir, vendor-exclude, multi-repo, build-all]
aliases: [graphify-readonly-repo-scratch-pattern]
---
# graphify sempre cria `graphify-out/` dentro do path escaneado — perigoso em repo read-only

**Contexto:** rodando `/graphify` ou pipeline próprio (`detect()`/`extract()`/`to_json()`) sobre um repo que é regra dura "nunca criar/editar/commitar nada" (ex: vault de domínio da empresa, mailerweb-brain).

**Sintoma:** por padrão o graphify (CLI e chamadas Python `detect(Path('.'))`, `extract(cache_root=Path('.'))`, `to_json(..., 'graphify-out/graph.json')`) sempre escreve uma pasta `graphify-out/` relativa ao **cwd/path escaneado** — não existe flag nativa pra redirecionar esse output pra fora do repo fonte.

**Causa:** o design do graphify assume que o repo escaneado é sempre gravável (cache incremental fica junto do código). Não há parâmetro de "output_dir" separado do "scan root" nas funções `detect`/`extract`/`to_json`.

**Solução:** bifurcar o fluxo pra repos read-only — rodar o `cd` numa pasta **scratch fora do repo** (ex: `dev-Brain/graph/.build-tmp/<slug>/`), mas apontar `detect(Path('<path-absoluto-do-repo>'), extra_excludes=[...])` pra ele como source. O `graphify-out/` nasce só na scratch. Copia `graph.json`/`GRAPH_REPORT.md` pro destino final (ex: `dev-Brain/graph/<slug>/`) e remove a scratch no fim. Repo original nunca recebe escrita — confirma com `git status --short` (deve ficar vazio).

**Evitar futuro:** antes de rodar qualquer pipeline de graphify/AST sobre um repo com regra de "não tocar" no CLAUDE.md do projeto, checar se é `cwd`-relativo. Vendor dirs (`node_modules`, `venv`, `.next`, `__pycache__`, dist, `.claude/worktrees`) já são cobertos pelo `graphify.detect._SKIP_DIRS`/`_is_noise_dir` por padrão — não precisa excluir manualmente. Mas dirs de dados não-vendor (ex: assets de mídia `data/` num monorepo) precisam de `extra_excludes` explícito no `detect()`, já que não são reconhecidos como "cache/build dir".

**Visto em:** [[daily/2026-07-30]] · script [[dev-Brain/graph/build-all.sh]]
