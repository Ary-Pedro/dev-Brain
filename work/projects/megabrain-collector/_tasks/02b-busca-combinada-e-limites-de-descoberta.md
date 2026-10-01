---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-api-contract-integration-20260929"
id: "cl-research-search-bounds-20260929"
title: "Validar busca combinada local + exploratória e limites"
type: "subtask"
status: "in-progress"
priority: "high"
start: "2026-09-30"
due: ""
progress: 75
assignees: ["[[pedro cezar]]"]
tags: ["api", "integracao", "contratos", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-api-contract-runtime-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T21:24:00-03:00"
---

# Validar busca combinada local + exploratória e limites

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]

## Resultado esperado

Com dados reais, verificar `stored_only`, `combined` e `exploratory_only`: consulta local, número máximo de queries, concorrência, limites por domínio, custo/cota e persistência de query/candidatos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Busca exploratória sempre obedece discovery/domain approval/SSRF e políticas de origem; categoria é filtro/editorial, não whitelist de um site.
- [ ] Candidatos são separados do material já salvo e só seleção explícita pode ser consumida como fonte pela história.
- [ ] Retorno informa query, domínio, data e truncamento; resultados repetidos/dedupe são explicáveis.


## Execução real — 2026-09-30

- MegaBrain API fez chamada real ao Collector com escopo `collect`, `mode=combined`, um termo de busca; Collector persistiu uma execução e retornou 3 candidatos (2 locais, 1 exploratório). Resolução de material real retornou 1 item, 0 ausentes.
- Auditoria do conteúdo dos candidatos detectou dois blocos locais tangenciais à lacuna sobre eleições; a busca local aceitava coincidências em palavras do detalhe, sem exigir aderência ao tópico breve.
- Corrigido `collector.research_materials._search_saved_materials` para exigir aderência ao tópico breve no título/início do texto ou a todos os âncoras (tópico com até 2 termos) no início. API sem mudança de schema.
- `ruff check collector/research_materials.py`, `git diff --check` e 5 testes focados passaram. Rebuild e revalidação em banco real pendentes.

## Continuação real — 2026-09-30 21:24 -03:00

- Corrigidos dois falsos positivos de eleições: busca local só aceita tópico breve aderente; ano numérico isolado não valida calendário genérico. Depois do rebuild, `stored_only` retornou só material eleitoral relevante.
- `exploratory_only` executado pelo cliente real do MegaBrain: 2 query runs persistidos, 5 candidatos de 5 domínios, resolução 5/5, sem IDs ausentes. Nova extração semântica limpou início de 3 artigos; 1 artigo permanece com navegação/relacionados e 1 é legitimamente longo e sinalizado `text_truncated=true`.
- Revisões 2 do mesmo URL não aparecem duplicadas em catálogo, contagens ou busca local; `query_id` e resolução por ID mantêm revisão histórica. 64 testes de pesquisa/extrator passaram; `ruff` e `git diff --check` passaram; API real pós-rebuild saudável.
- Ainda aberto para review final: auditar política de domínio/SSRF end-to-end e medir qualidade por amostra diversa, não só notícias eleitorais. `calendarena.com` permanece como material real com categoria `noticias` de uma busca anterior falso-positiva; não foi apagado sem trilha editorial.
