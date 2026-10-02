---
tags: [lesson, ai, database]
keywords: [llm, evidence, entity-resolution, quote, transaction, html-boilerplate]
aliases: [evidencia-antes-da-identidade-em-extracao-llm]
---

# Validar evidência antes de propor identidade

**Contexto:** pipeline que extrai candidatos de fatos de páginas e cria fila de entidades ambíguas.

**Sintoma:** fila de homônimos/metadados cresce sem claims; candidatos citam navegação ou texto não encontrado; SQLite bloqueia ao abrir outra conexão após rejeição não comitada.

**Causa:** página inteira usada como texto e checagem de identidade antes da citação; proposta e rejeição persistidas em transações separadas.

**Solução:** selecionar corpo do artigo por estrutura sem depender de domínio único; validar quote literal contra revisão salva; só então propor identidade. Inserir proposta e rejeição na mesma transação. Revisão humana por rejeição, com `entity_id` explícito e replay idempotente sem nova LLM.

**Evitar futuro:** candidato rejeitado não é fato; nome não é identidade estável; não afirmar materialização até consulta devolver claim com evidência real.

**Visto em:** [[daily/2026-10-01]] · stack [[database]]
