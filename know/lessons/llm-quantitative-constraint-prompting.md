---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, llm, prompting]
keywords: [prompt, word-count, budget, dialogue, groq, faixa-vaga, geracao-curta]
aliases: [llm-quantitative-constraint-prompting]
---
# LLM ignora restrição quantitativa vaga em prompt ("60-120 palavras")

**Contexto:** gerar conteúdo estruturado (diálogo, roteiro, lista) com LLM (Groq/etc) onde um gate determinístico depois valida contagem/estrutura exata.

**Sintoma:** modelo retorna muito menos do que o pedido (ex.: pedido "60-120 palavras, 2-3 segmentos por cena" → veio ~10 palavras, 1 segmento) e o gate reprova em loop.

**Causa:** faixas vagas ("entre X e Y", "2-3 itens") deixam o modelo escolher o mínimo ou improvisar estrutura; ele não trata a restrição como obrigatória.

**Solução:** trocar a instrução vaga por regra estrutural EXATA + janela numérica testada empiricamente:
- "EXATAMENTE 2 segmentos por cena" em vez de "2-3 segmentos"
- janela de total calibrada por tentativa (ex.: 70-110 palavras, não 60-120) — ajustar até o modelo convergir de forma consistente
- alimentar o motivo da reprovação do gate de volta no próximo prompt (retry-with-feedback), não só repetir o mesmo prompt

**Evitar futuro:** ao prompt-engenheirar geração validada por gate quantitativo, comece com contagem EXATA (não faixa) e só abra faixa depois de confirmar que o modelo respeita o mínimo. Sempre ter um loop de retry que injeta o motivo da falha no prompt seguinte.

**Visto em:** [[daily/2026-07-19]] · projeto MegaBrain, `workers/megabrain/story/dialogue.py`

## Caso adicional — constraints de conteúdo também precisam de gate em cada etapa

**Contexto:** roteiro multi-etapas em que cards/outline e diálogo são gerados separadamente a partir de atos-fonte.

**Sintoma:** outline/card dizia “poupa”, mas cena e fala substituíam isso por perseguição ou pedido de ajuda; o gate global de cobertura de eventos não detectava alteração semântica em descendentes.

**Causa:** validar só o `source_event_map` e a presença lexical num outline deixa cards e diálogo livres para trocar o ato central. Decompor a escrita por cena facilitou localizar erro, mas ainda não garantiu saída válida sob o provider disponível.

**Evitar futuro:** propague o vínculo `source_event → beat → scene card → segmento` e rejeite a etapa descendente se perder a ação central. Trate falha do modelo como incompleta; não reduza critério de qualidade nem injete conteúdo determinístico para fazer o gate passar. Revalide o roteiro compilado contra a fonte e pelo endpoint de qualidade antes de declarar pronto.
