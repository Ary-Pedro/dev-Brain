---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, codex, sandbox, antigravity]
keywords: [codex, sandbox, read-only, mount, ro, escritura]
aliases: [codex-sandbox-readonly]
---
# .codex é read-only dentro do sandbox Codex

**Contexto:** Ao rodar no ambiente sandbox do Antigravity/Codex
**Sintoma:** `touch: cannot touch '/home/pedroczar/.codex/...': Read-only file system`
**Causa:** O volume é montado como `ro` pelo orchestrador do sandbox: `/dev/sdd ... (ro,...)`
**Solução:** Criar conteúdo em mirror acessível (ex: `dev-Brain/codex-mirror/`) e usar script `apply-codex-mirror.sh` para aplicar no host onde `.codex` é diretório normal com escrita livre
**Evitar futuro:** Nunca tentar escrever direto em `.codex` de dentro do sandbox; sempre usar o padrão mirror + script
**Visto em:** [[daily/2026-08-10]] · setup [[antigravity-mirror-manifest]]
