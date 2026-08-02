---
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
confidence: high
last_verified: 2026-08-02
token_policy: full
tags: [lesson, ai, prompting, maintainability]
keywords: [system_prompts.yaml, SystemPromptRegistry, prompt hardcoded, audit_system_prompts, lint AST, fonte única]
aliases: [prompt-single-source-yaml]
---

# Prompt de produção precisa de fonte única versionada, não f-string espalhada

**Contexto:** qualquer sistema com mais de 2-3 chamadas de LLM em produção.

**Sintoma evitado:** cada endpoint/serviço monta o próprio prompt em f-string inline; revisar tom, corrigir
um bug de instrução ou auditar segurança exige grep no código inteiro, e duas cópias do "mesmo" prompt
divergem sem ninguém notar.

**Causa:** prompt tratado como detalhe de implementação da função, não como artefato versionado e revisável
por si só.

**Solução:** um arquivo único (`system_prompts.yaml` ou equivalente) com todas as chaves de prompt +
registry que resolve por chave + job de CI que audita/lint (AST) e **bloqueia** prompt hardcoded novo fora do
registry.

**Evitar futuro:** ao adicionar a segunda ou terceira chamada de LLM num serviço, parar e criar o registry
antes da terceira. Gate de CI só vale se for bloqueante — o MailerWeb tem o lint mas ele está `when: manual`
no MR, ou seja, não trava merge nenhum; não repetir esse erro.

**Visto em:** MailerWeb — `apps/ai_engine.md:42`, `patterns.md:25-27` (registry + lint AST, porém gate manual
não bloqueante — `deploy-ci.md:10`, `debitos-tecnicos.md:13`). MegaBrain — prompts hoje em f-string
espalhada por `workers/megabrain/api.py` e `story/*.py`; nenhum registry ainda.
