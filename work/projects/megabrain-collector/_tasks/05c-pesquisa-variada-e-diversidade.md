---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[05-discovery-cobertura-e-politica-de-origens|P2 — Ampliar cobertura com descoberta genérica e governada]]"
id: cl-search-diversity-20260929
title: Avaliar diversidade e eficácia das pesquisas exploratórias
type: subtask
status: done
priority: medium
start: 2026-10-02
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - discovery
  - sources
  - governance
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[02b-busca-combinada-e-limites-de-descoberta|Validar busca combinada local + exploratória e limites]]"
  - "[[05a-mapear-cobertura-de-origens-e-formatos|Mapear cobertura de fontes, formatos e lacunas]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T05:22:00-03:00
---

# Avaliar diversidade e eficácia das pesquisas exploratórias

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[05-discovery-cobertura-e-politica-de-origens|P2 — Ampliar cobertura com descoberta genérica e governada]]

## Resultado esperado

Revisar queries múltiplas, variação de domínios, duplicação e relevância nas chamadas de research; evitar que a fonte dominante ou um buscador determine todas as respostas.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Relatório mostra domínio/adapter/query e material realmente salvo, não só URL candidata.
- [x] Repetições e fontes sobrepostas são detectáveis; usuário pode alterar consulta/categorias.
- [x] A API informa cobertura limitada sem fingir resultados para preencher quota.

## Evidência operacional — 2026-10-02

Consultado o PostgreSQL real do container `source-collector-collector-postgres-1` em modo somente leitura. Agregação por categoria/modo juntando `research_query_runs`, `research_query_items` e `research_materials`; nenhum dado foi inserido/modificado neste levantamento.

- Pesquisa narrativa/factual tem **51 materiais** no estado atual consultado: **49 SearXNG (41 hostnames)** e **2 Wikimedia (1 hostname)**; as duas entradas Wikimedia são legado de `novela_tropos`. As buscas de narrativa recentes foram todas via SearXNG.
- Execuções recentes mostram consultas e persistência rastreáveis: `historias/combined`, query “lenda da mula sem cabeça origem maldição”: 2 execuções, 3 materiais, 3 hosts; um material disponível `6aee5e66-8ce4-4b54-a04c-9c3e7669feb9` (m.suapesquisa.com), reaproveitado por 2 execuções. Query “boto cor de rosa lenda amazônica transformação personagem”: 2 materiais/hosts; 1 disponível (`469dbf67-8851-4270-b8d6-4a7f6f7768fb`, elloeducar.com.br) e 1 candidato (Wikipédia). São textos efetivamente persistidos, não somente URLs.
- Sobreposição: **12 IDs de material** aparecem ligados a mais de uma execução. `query_ids` no contrato preserva essa relação, sem duplicar material; query, categoria, adapter/provedor, host, status, revisão/hash e data ficam disponíveis para explicar a origem.
- Exemplo de busca ruim que não deve ser confundido com cobertura: query de “consequência do ataque / reconstruir confiança / versões do Menino e o Lobo” trouxe 5 materiais de sites de aconselhamento sobre confiança, todos `candidate`, nenhum material relevante já aprovado por esse status. A API não promove candidato automaticamente nem converte esses resultados em base disponível.
- Cobertura limitada é explícita no contrato `ResearchCandidatesResponse`: `executed_queries` com IDs e contagens, `counts` separado em local/descoberta, `categories_scanned`, `scan_truncated` e `limitations`. Discovery é limitado a até 3 queries exploratórias e 5 candidatos por chamada; query, termos e categorias são entradas ajustáveis pelo cliente. Resposta vazia/parcial recebe limitação textual, não resultados artificiais.
- Totais por modo também expõem lacunas: `historias/combined` = 6 runs, 11 links, 10 materiais (2 available/8 candidate); `historias/stored_only` = 5 runs, 4 materiais (4 available); `noticias/exploratory_only` = 4 runs, 10 links/10 materiais (5 available/5 candidate), mas concentrados em 5 hosts e um adapter.

### Revisão do resultado

1. **Relatório com adapter/query/domínio e material salvo — atendido.** IDs/títulos/hosts/status acima são linhas reais do banco.
2. **Sobreposição detectável e consultas/categorias ajustáveis — atendido.** Relação em `query_ids`; inputs e limite constam do contrato da API.
3. **Cobertura limitada explicitada — atendido.** Campos `limitations`, `scan_truncated`, contagens e orçamento limitado; candidatos permanecem separados do catálogo disponível.

**Conclusão do escopo desta tarefa: done.** Isso conclui a avaliação, não afirma diversidade adequada em produção. A lacuna relevante foi encontrada: descoberta narrativa/factual está concentrada em um adapter ativo (SearXNG); diversidade de hostnames não equivale a diversidade de motores/provedores, precisão editorial ou qualidade. O relatório não recomenda diversificar automaticamente sem avaliar provedores/configuração e política de origem. Ver task follow-up de catálogo/avaliação de adapters, se criado no backlog.
