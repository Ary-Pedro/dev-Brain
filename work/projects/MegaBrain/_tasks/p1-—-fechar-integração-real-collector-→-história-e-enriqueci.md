---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId:
id: mb-live-story-flow-20260929
title: P1 — Fechar integração real Collector → história e enriquecimento
type: task
status: in-progress
priority: high
start: ""
due: ""
progress: 90
assignees:
  - "[[pedro cezar]]"
tags:
  - api
  - historias
  - collector
  - e2e
  - backlog-2026-09-29
subtaskIds:
  - "[[02a-validar-fronteira-das-apis-em-runtime|Validar fronteira das APIs em runtime]]"
  - "[[02b-gerar-e-auditar-agrupamento-real|Gerar e auditar agrupamento/sinopse com rota autorizada]]"
  - "[[02c-fechar-pesquisa-de-lacuna-e-reescrita|Fechar ciclo de lacuna, candidatos e reescrita]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T13:34:00-03:00
---

# P1 — Fechar integração real Collector → história e enriquecimento



## Resultado esperado

Fazer as duas APIs trabalharem no fluxo pretendido: MegaBrain lê categorias e blocos já salvos; pede pesquisa de lacunas ao Collector; exibe candidatos; pessoa seleciona; MegaBrain reescreve história. Fonte é referencial transitório, com autoria e acervo final próprios. Não existe relação 1:1 consulta/fonte/vídeo.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

Project: [[MegaBrain|MegaBrain]]

## Subtasks
- [x] [[02a-validar-fronteira-das-apis-em-runtime|Validar fronteira das APIs em runtime]]
- [ ] [[02b-gerar-e-auditar-agrupamento-real|Gerar e auditar agrupamento/sinopse com rota autorizada]]
- [ ] [[02c-fechar-pesquisa-de-lacuna-e-reescrita|Fechar ciclo de lacuna, candidatos e reescrita]]

## Revisão consolidada reaberta — 2026-10-01 23:20 -03:00

- Pai entrou no fluxo Todo → In-progress para revisão das três subtarefas e da integração real; 02a/02b foram revalidadas com APIs atuais e 02c tem registro de execução real, seleção e reescrita.


## Revisão final do grupo — 2026-10-01 23:24 -03:00

- Revisadas as três subtarefas concluídas. Testes de fluxo: 39 passed; Ruff limpo. Smoke real: readiness MegaBrain/Collector e Studio 200; proxy de categorias 200 (6), 16 perfis e grupos carregados via HTTP. Evidência real anterior cobre busca local/exploratória, seleção, reescrita e revisão versionada.
- Controle editorial observado no estado vivo: grupo 2 `defined`, sinopse atual, 4 fontes selecionadas/4 domínios, 1 fonte truncada claramente marcada, sem repetição literal de 10 palavras; grupo 1 permanece `draft` por arco insuficiente/cópia detectada. Texto de fonte continua transitório pela API Collector.
- Sem findings que impeçam fechar o escopo integração→agrupamento→enriquecimento. Roteiro aprovado e MP4 final permanecem em tarefas downstream próprias; não foram simulados ou alegados aqui. Grupo movido para `done`.

## Reaberta após auditoria do estado atual — 2026-10-02

- As chamadas de integração, agrupamento e enriquecimento foram comprovadas antes; não são falsos recursos. Reaberto porque a seleção de materiais no grupo 2 mudou após o review e a sinopse ficou marcada `synopsis_stale=true`. O encadeamento existe, mas a história atual ainda não foi sincronizada com sua base selecionada.
- Retomar pelos fluxos reais, sem escrever texto manualmente nem copiar fontes. Esta auditoria foi somente leitura e não fez nova chamada a modelo.

