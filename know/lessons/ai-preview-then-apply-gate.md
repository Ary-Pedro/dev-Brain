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
tags: [lesson, ai, ux, frontend, human-in-the-loop]
keywords: [preview_only, execute_plan, interact, human-in-the-loop, aplicar, prévia, gate humano, copilot, alignment-dialog]
aliases: [ai-preview-then-apply-gate]
---

# IA que escreve estado precisa de gate prévia→aplicar explícito

**Contexto:** qualquer feature onde a IA gera conteúdo que será persistido (copy, campanha, automação,
roteiro, descrição de personagem).

**Sintoma evitado:** IA aplica direto no campo/banco sem o humano ver antes — quando erra (troca o assunto,
alucina, ignora o que já estava escrito), o dano já está feito e o usuário só descobre depois.

**Causa:** tratar "gerar" e "aplicar" como a mesma operação. Sem fronteira, não há chance de revisão.

**Solução:** separar sempre em duas fases, nunca uma: `interact(preview_only)` devolve um **plano/proposta**
sem tocar em estado; `execute_plan`/aplicar só roda depois de confirmação humana explícita. Nenhuma
tool-function/mutação escreve durante a fase de prévia.

**Evitar futuro:** ao desenhar qualquer assistente de IA que produz conteúdo final, comece pelo diálogo
prévia→aplicar, não pelo botão que já escreve. Feedback de progresso pode ser streaming (SSE) — não muda a
regra: só o **aceite** libera a escrita.

**Visto em:** MailerWeb — `apps/ai_engine.md:36-38` (copilot `interact`/`execute_plan`). MegaBrain —
`apps/studio/components/ui/AiAlignmentDialog.tsx` implementa o mesmo padrão (alinhar → prévia → aplicar) de
forma independente; validação cruzada de que o desenho está correto.

**Pendência aberta (MegaBrain):** `BlockAssist` aplica o bloco inteiro de uma vez; falta aceite/rejeição
**campo a campo** na prévia — o MailerWeb também não cobre esse refinamento.
