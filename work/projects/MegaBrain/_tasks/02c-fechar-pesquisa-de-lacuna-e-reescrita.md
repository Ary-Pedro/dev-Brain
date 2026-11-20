---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[p1-—-fechar-integração-real-collector-→-história-e-enriqueci|P1 — Fechar integração real Collector → história e enriquecimento]]"
id: mb-gap-search-rewrite-20260929
title: Fechar ciclo de lacuna, candidatos e reescrita
type: subtask
status: in-progress
priority: high
start: ""
due: ""
progress: 85
assignees:
  - "[[pedro cezar]]"
tags:
  - api
  - historias
  - collector
  - e2e
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[02b-gerar-e-auditar-agrupamento-real|Gerar e auditar agrupamento/sinopse com rota autorizada]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T13:34:00-03:00
---

# Fechar ciclo de lacuna, candidatos e reescrita

Project: [[MegaBrain|MegaBrain]]
Parent: [[02-fluxo-real-collector-ate-sinopse|P1 — Fechar integração real Collector → história e enriquecimento]]

## Resultado esperado

Validar descrição breve e detalhada, geração de termos, pesquisa local em blocos existentes e descoberta exploratória simultânea no Collector, seleção humana e revisão da história anterior com novas referências.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Busca retorna candidatos por bloco com categoria, texto disponível, query, domínio, data e truncamento; mantém fontes separadas até seleção humana.
- [x] Remover fonte da história e pedir pendência nova não apaga outras referências nem exige novo vídeo por fonte.
- [x] Reescrita integra história antiga, lacuna e referências selecionadas; registra nova versão e não copia conteúdo literal das fontes.

## Execução real — 2026-09-30 21:28

- Grupo 2 pesquisou lacuna curta/longa: modelo gerou 10 termos; Collector executou três query runs, cinco candidatos de cinco domínios, com textos persistidos e proveniência. Os resultados foram genéricos sobre reconstrução de confiança, úteis só como contexto; um candidato foi selecionado explicitamente, dois materiais redundantes removidos da história sem exclusão no Collector.
- `POST /story-groups/2/rewrite` 200: sinopse revisão 2 integra base anterior, lacuna e nova referência; revisão 3 após associar projeto. Auditoria detectou reprodução literal da moral de uma fonte; gate mecânico agora recusa essa saída. Reescrita limpa em andamento; ainda não marcar `done`.
- Limitação: duas queries exploratórias não retornaram candidatos; a API declarou rota de descoberta indisponível e preservou os cinco resultados obtidos.

## Review final — 2026-09-30 21:35 -03:00

- API real: pedido de enriquecimento 1 `completed`, 10 termos, 3 queries rastreáveis, 5 candidatos; seleção explícita de 1 e desmarcação de 2 originais. Grupo 2 manteve quatro referências selecionadas e nenhuma foi apagada do Collector.
- Reescrita revisão 2 incorporou a lacuna, mas auditoria detectou moral copiada. Gate de 10 palavras literais foi adicionado a agrupamento/reescrita; revisão 4 passou pelo gate e foi auditada contra os quatro textos resolvidos: zero janelas exatas de dez palavras. Versão anterior preservada no histórico, pauta da revisão 4 materializada separadamente (ideia 263 supersede 262).
- 24 testes do workflow passaram. Qualidade audiovisual e agrupamento temático são gates separados ainda abertos.

## Reaberta após auditoria do estado atual — 2026-10-02

- Pesquisa e reescrita foram de fato executadas antes e os registros/versionamento permanecem. Porém, depois da mudança de seleção de materiais do grupo 2, a sinopse atual ficou `synopsis_stale=true`; a última versão não reflete a base de referências escolhida hoje.
- Logo, o fluxo funcionou historicamente, mas a entrega atual não está pronta para seguir a roteiro. Reabrir para reconciliar a nova base, gerar revisão e validar que ela integra lacuna e materiais selecionados sem cópia literal.
- Nenhuma chamada paga ou alteração de dados foi feita nesta auditoria.

