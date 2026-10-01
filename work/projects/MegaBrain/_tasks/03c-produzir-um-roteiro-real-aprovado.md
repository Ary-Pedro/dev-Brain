---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-script-quality-20260929"
id: "mb-approved-real-script-20260929"
title: "Concluir uma história real até roteiro aprovado"
type: "subtask"
status: "in-progress"
priority: "high"
start: ""
due: ""
progress: 60
assignees: ["[[pedro cezar]]"]
tags: ["roteiro", "qualidade", "workflow", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-gap-search-rewrite-20260929", "mb-script-quality-review-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T21:48:00-03:00"
---

# Concluir uma história real até roteiro aprovado

Project: [[MegaBrain|MegaBrain]]
Parent: [[03-roteiro-completo-e-qualidade-editorial|P1 — Garantir roteiro completo, campo a campo, com aprovação humana]]

## Resultado esperado

Após corrigir disponibilidade/configuração do provider e integrar Collector, percorrer fluxo real com material salvo ou autoria manual explicitamente escolhida. Avaliar roteiro final sem exigir que usuário leia blocos internos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Existe história real, completa e aprovada pela pessoa; cenário/estilo/categoria são coerentes.
- [ ] Evidência distingue Collector utilizado, fontes selecionadas, resposta de IA, gravação, revisão e aprovação humana.
- [ ] Sem fallback/mock, sem usar texto de fonte como conteúdo final e sem marcar aprovado quando provider rejeita.

## Execução real — 2026-09-30 21:39

- Grupo narrativo 2 reescrito (revisão 4, 4 referências selecionadas, zero janelas exatas de 10 palavras com fonte), associado ao projeto 34, universo 40, classificação 3 e materializado como ideia 263.
- Primeira tentativa de workflow retornou 503 porque Temporal estava desligado; orquestrador foi iniciado. Segunda tentativa criou workflow, mas roteirização falhou: apesar de `llm_route=text-cloudflare-brain2`, o worker chamou Groq e recebeu 429. Causa rastreada ao decoder Temporal: união de dataclasses tentava `PipelineActivityInput` antes de `PipelineActivityRoutedInput` e descartava silenciosamente o campo novo. Ordem corrigida e `llm_route` exigido; teste real de serialização confirma compatibilidade com payload antigo e int legado. Reexecução pendente.

## Rodadas de roteiro — 2026-09-30 21:48

- Nova execução usou exclusivamente Cloudflare (telemetria 463–467), mas o roteiro foi reprovado por CTA/hook faltando. Revisão e reparo genéricos omitiam esses campos obrigatórios; prompts corrigidos.
- Rodada seguinte (Cloudflare 468–472) ainda falhou: candidato final sem cenas. Adicionado esquema JSON explícito para `hook`, `beats`, `cta`, `caption`, `hashtags` nos prompts de rascunho/revisão/reparo e diagnóstico estrutural sem texto-fonte. Terceira execução em andamento. Nenhum script foi salvo ou aprovado indevidamente nas duas falhas.
