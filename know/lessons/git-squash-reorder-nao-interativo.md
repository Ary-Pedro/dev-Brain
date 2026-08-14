---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, git]
keywords: [git rebase interactive, squash, reorder commits, GIT_SEQUENCE_EDITOR, GIT_EDITOR, non-interactive rebase]
aliases: [git-squash-reorder-nao-interativo]
---
# Redistribuir um diff grande em commits temáticos, ou reordenar/squashar sem editor interativo

**Contexto:** branch com muitos commits (ex.: 15) misturados — pares de título duplicado, commit no lugar errado, fixup solto — precisando virar um histórico limpo antes de review, sem um agente/CLI conseguir abrir um editor interativo.

**Sintoma:** precisa (a) redistribuir 89+ arquivos de N commits em M commits temáticos, ou (b) reordenar/squashar 1-2 commits específicos sem travar esperando `$EDITOR`.

**Causa:** `git rebase -i` por padrão abre um editor interativo pro todo-list E outro pra mensagem de squash — inviável em ambiente não-interativo.

**Solução:**
- **Redistribuir diff inteiro em commits temáticos:** `git reset --soft <merge-base>` — move o branch ref pro merge-base, mas mantém todo o conteúdo das commits antigas no index (staged) + working tree intocado. Depois, por tema: `git add <paths-do-tema>` seguido de `git commit -m "..."`, repetindo. Nada se perde, e cada commit final é 100% controlado.
- **Reordenar/squashar sem editor:** escrever o todo-list desejado num arquivo e rodar `GIT_SEQUENCE_EDITOR="cp /tmp/todo.txt" git rebase -i <base>` — o `cp` substitui a abertura do editor pelo arquivo já pronto. Pra combinar mensagens de um `squash`/`reword`, `GIT_EDITOR="cp /tmp/msg.txt" git rebase -i <base>` faz o mesmo pro corpo da mensagem final.
- Squash concatena as mensagens originais por padrão se `GIT_EDITOR` não for setado — sempre revisar/limpar a mensagem final com `reword` + `GIT_EDITOR` separado, senão fica com dois títulos colados.

**Evitar futuro:** sempre confirmar branch já com push feito antes de reescrever histórico — vai exigir `--force-with-lease` no push seguinte. Rodar a suíte de testes de novo depois do rebase, mesmo que o diff final seja idêntico (a árvore pode ser igual, mas vale confirmar).

**Visto em:** [[daily/2026-08-07]]
