---
type: decision
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: human
status: active
last_verified: 2026-09-01
token_policy: full
tags: [decision, obsidian, git, github, sync]
---

# ADR-0007 — GitHub como sincronização única do dev-Brain

## Contexto

O vault é usado no Obsidian Windows, em ferramentas no WSL e em clones de outras máquinas. Cópia direta entre Windows e WSL criaria uma segunda fonte de verdade e não atenderia clones remotos.

## Decisão

Usar somente `origin` no GitHub (`Ary-Pedro/dev-Brain`) como transporte:

- Obsidian desktop: plugin `obsidian-git`;
- WSL/Linux sem Obsidian aberto: serviço `dev-brain-git-autosync.service`;
- clone novo: `scripts/bootstrap-obsidian.sh` restaura plugins e identidade Git local;
- Obsidian Sync oficial permanece desligado;
- conflitos não usam estratégia automática `ours`/`theirs`.

## Consequências

- Notas chegam às outras máquinas em aproximadamente 20–60 segundos enquanto os processos estão ativos.
- GitHub mantém histórico, auditoria e bootstrap de clones.
- Alterações simultâneas na mesma nota ainda podem conflitar; automação interrompe sem descartar conteúdo.
- Credenciais continuam locais no Git Credential Manager/credential helper e nunca entram no vault.
- Binários `main.js`/`styles.css` dos plugins seguem ignorados; um clone novo executa o bootstrap uma vez.
