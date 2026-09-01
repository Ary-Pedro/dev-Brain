---
tags: [lesson, django, migrations, git, gitlab-mr]
keywords: [migration, add-add, conflito, merge-base, staging, main, dependencies, dangling, merge-tree]
aliases: [django-migration-add-add-conflito-staging-main]
---

# MR aponta pra `staging`, mas divergência gigante com `main` — achar o conflito real antes de resolver

**Contexto:** feature branch criada a partir de `main` (branch mais estável), mas o MR no
GitLab tem como alvo `staging`, que está bem atrasada em relação a `main` (dezenas/centenas de
commits de diferença). GitLab acusa conflito na MR.

**Sintoma:** `git diff origin/staging...HEAD --stat` retorna centenas de arquivos alterados —
não dá pra saber, só olhando isso, qual é o conflito de verdade que o GitLab está vendo.

**Causa:** a maior parte do diff é só `staging` atrasada (não pegou commits que já estão em
`main`), não conflito. O conflito real costuma ser um subconjunto minúsculo — no caso
observado, uma única migration Django (`0057_telecomratecard.py`) criada independentemente nas
duas branches com dependency diferente (`staging` apontava pra uma migration merge
(`0056_merge_20260820_2040`) que nem existe nela — bug já corrigido em `main` via outra
migration merge (`0056_merge_20260820_1815`)).

**Solução:**
1. Não confiar no diff de 3 pontos pra escopo do conflito — rodar
   `git merge --no-commit --no-ff origin/<branch-alvo>` local (não destrutivo, dá pra abortar
   com `git merge --abort`) e deixar o git apontar exatamente quais arquivos entram em
   conflito (`CONFLICT (add/add)` etc.).
2. Pra cada arquivo em conflito, decidir lado a favor da branch mais estável (aqui, `main`):
   `git checkout --ours <arquivo>` (ou `--theirs`, dependendo de qual lado é `HEAD` no merge)
   + `git add`.
3. Confirmar que o arquivo resolvido bate exatamente com a versão da branch de referência:
   `git diff --cached HEAD -- <arquivo>` deve vir vazio.
4. Commit do merge + push.

**Evitar futuro:** quando o alvo do MR não é a branch de onde a feature nasceu, sempre separar
mentalmente "diff total" de "conflito real" — o segundo é sempre um subconjunto, geralmente
muito menor, e só um merge real (mesmo que abortável) revela isso com certeza.

**Visto em:** [[daily/2026-08-24]] · MR #438, branch
`feature/677-form-missing-list-or-destination` → `staging`, projeto `mailerweb.panel.v2`.
