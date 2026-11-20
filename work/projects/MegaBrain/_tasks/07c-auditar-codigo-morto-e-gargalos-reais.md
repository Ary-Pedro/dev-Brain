---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]"
id: mb-code-audit-performance-20260929
title: Auditar código morto, redundâncias e gargalos com evidência
type: subtask
status: done
priority: medium
start: 2026-10-02
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - arquitetura
  - performance
  - confiabilidade
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T11:25:00-03:00
---

# Auditar código morto, redundâncias e gargalos com evidência

Project: [[MegaBrain|MegaBrain]]
Parent: [[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]

## Resultado esperado

Rever working tree extensa e comparar rotas 410, componentes antigos, polling, adapters, queries e workers; separar defeito atual de legado intencional antes de propor remoção.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Relatório lista findings por prioridade, arquivo/rota/consulta, evidência de uso ou ausência, impacto e validação.
- [x] Somente código comprovadamente não usado é proposto para remoção; não executar git clean/reset nem apagar alterações locais.
- [x] Gargalos são medidos com chamadas/queries/tempo reais e correção sugerida tem critério de melhora.


## Execução e auditoria — 2026-10-02

- Auditoria baseada em commits locais `0c4a85f` e `d752755`, branch `agent/backlog-loop`; working tree limpa. Nenhum `git clean`, reset ou descarte de alterações.
- Remoção comprovada: `@refinedev/core`, `@refinedev/simple-rest` e Tiptap não tinham consumidores nos fluxos usados; remoção reduz dependências e lockfile. Rotas HTTP 410 preservadas porque redirects e testes de compatibilidade ainda as exercitam.
- Gargalo real: `workers/megabrain/api.py::_temporal_client()` criava conexão Temporal por requisição; agora cliente/canal são cacheados em `app.state` com lock de criação. Teste concorrente comprova uma conexão para 8 requisições.
- Gargalo de UI: polling constante de fila, workflow e job mesmo sem atividade; adaptado para intervalos lentos em fila vazia e polling ativo somente com workflow/job ativo.
- Evidência de performance documentada no relatório da execução: `/production-queue` vazio (71 bytes), 6 amostras pré-cache mediana 59,03 ms; pós-cache uma primeira chamada fria 530 ms e amostras quentes mediana 19,87 ms (mediana total 22,59 ms). Amostra pequena, vazia e local; não generalizar para carga.
- Revalidação atual: `pytest` focado em cache Temporal + production queue = **19 passed**; health HTTP **200**, production queue **200 / 71 bytes / 28,6 ms**, catálogo Collector **200**; containers MegaBrain API/Studio e Postgres saudáveis.
- Review do diff/commits: correções limitadas aos gargalos encontrados; nenhuma remoção de compatibilidade sem prova. Sem novos findings bloqueadores para esta entrega.


## Review final — 2026-10-02

Aprovado: testes reais focados passaram (19/19), endpoints live responderam 200 e os achados têm evidência rastreável. Limite da medição de latência está explícito. Status `done`.
