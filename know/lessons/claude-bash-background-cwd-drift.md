---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, claude-code, bash]
keywords: [cwd, background, bash, claude-code, wrong-directory, cd, working-directory]
aliases: [claude-bash-background-cwd-drift]
---
# Claude Code: comandos bash em background silenciosamente rodam fora do CWD esperado

**Contexto:** sessão longa com múltiplos comandos Bash em background (`run_in_background`), alguns envolvendo `cd` pra subdiretório (ex.: `cd apps/studio && npm ...`).

**Sintoma:** comandos subsequentes que deveriam rodar na raiz do repo executam de dentro do subdiretório sem aviso — resultado: edições/criações de arquivo caem no lugar errado (`docker-compose.yml` "no such target", `Dockerfile` nunca criado onde devia, `make` falhando com "No rule to make target" por rodar fora de onde está o Makefile). O sintoma só aparece indiretamente (erro de arquivo ausente/malformado), não como erro de diretório.

**Causa:** um `cd` dentro de um shell em background não necessariamente reseta pro shell seguinte; o estado de CWD "vaza" entre comandos de forma não óbvia.

**Solução:** ao suspeitar de erro estranho de "arquivo não existe"/"no rule to make target", primeiro confirmar CWD real com `pwd` antes de mais nada. Depois, sempre usar paths absolutos nos comandos (nunca depender de `cd` prévio), e verificar resultado de edições com `grep -c`/`ls` no path absoluto antes de seguir pro próximo passo.

**Evitar futuro:** preferir sempre paths absolutos em comandos Bash desta ferramenta, especialmente em sessões longas com muitos comandos em background. Nunca assumir que o CWD é o mesmo do início da sessão.

**Visto em:** [[daily/2026-07-19]] · projeto MegaBrain (Direção 2.0, pedaços 3-5)
