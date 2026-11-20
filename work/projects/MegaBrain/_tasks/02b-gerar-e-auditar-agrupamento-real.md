---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[p1-—-fechar-integração-real-collector-→-história-e-enriqueci|P1 — Fechar integração real Collector → história e enriquecimento]]"
id: mb-real-group-synopsis-20260929
title: Gerar e auditar agrupamento/sinopse com rota autorizada
type: subtask
status: in-progress
priority: high
start: ""
due: ""
progress: 80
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
  - "[[02a-validar-fronteira-das-apis-em-runtime|Validar fronteira das APIs em runtime]]"
  - "[[01c-custo-cotas-e-qualificacao-de-rotas|Exibir custo, cotas e qualificação real das rotas]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T13:34:00-03:00
---

# Gerar e auditar agrupamento/sinopse com rota autorizada

Project: [[MegaBrain|MegaBrain]]
Parent: [[02-fluxo-real-collector-ate-sinopse|P1 — Fechar integração real Collector → história e enriquecimento]]

## Resultado esperado

Repetir apenas quando houver rota textual utilizável, explícita e com custo/quota compreendidos. A rodada de 29/09 teve cinco respostas 429 e persistiu zero grupos/sinopses; não repetir a chamada enquanto a rota estiver limitada.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Uma chamada real produz grupo e sinopse breve/longa persistidos, com referências rastreáveis a materiais salvos.
- [x] Pessoa consegue rejeitar/editar o grupo; material redundante ou sem texto integral aparece claramente.
- [x] Qualidade avaliada pela suficiência narrativa, diversidade/relevância dos blocos e independência/autoria; conexão/preflight isolado não passa.

## Execução real — 2026-09-30 21:25

- `POST /story-groups/collect-ideas` pela API real com Cloudflare autorizado: grupo 1 (3 fontes de sereias) e grupo 2 (5 fontes do Pastor e o Lobo), ambos persistidos com sinopses e IDs do Collector. O grupo 2 possui começo, conflito e consequência; grupo 1 falhou no gate editorial por sinopse enciclopédica sem arco dramático.
- Auditoria de cópia em grupo 2 encontrou uma frase de 10+ palavras iguais a uma fonte de fábula. Incluído gate de cópia longa em agrupamento e reescrita; 24 testes de workflow passaram. O grupo existente está sendo reescrito para sanar o legado antes de roteiro.
- A tarefa permanece em andamento porque uma chamada funcional não basta para aprovar qualidade de todo agrupamento.

## Revisão real de grupos e correção de estado — 2026-10-01 17:02 -03:00

- Stack das branches atuais ativa. Grupo 2 continua `defined`: sinopse breve/longa tem começo, mentira, conflito real, perda, tentativa concreta de reparar com doação de ovelha e conclusão. Quatro materiais selecionados foram resolvidos via HTTP do Collector (4/4, 0 ausentes, 4 domínios); gate de passagem literal longa passou. Fontes servem de referência; gesto final é autoria da releitura, não atribuição falsa ao texto-fonte. A suficiência é para base narrativa, não para roteiro automaticamente aprovado.
- Grupo 1 tinha três fontes integrais de sereias (3 domínios), mas sinopse meramente enciclopédica, sem protagonista, conflito ou desfecho. Revisão humana reprovou sua definição: `PATCH /story-groups/1` para `draft`, preservando fontes e texto para enriquecimento. API antes ignorava `draft` explícito quando a sinopse continha texto; corrigido em `groups.patch_group`, teste de regressão e commit `25fc3b8`. PATCH/GET reais retornaram `draft` e 3 referências preservadas.
- Suíte completa MegaBrain: 795 passed, 54 skipped, 58 subtests; Ruff e diff check limpos. Um grupo adequado e outro retido corretamente, com edição/rejeição operacionais. `in-review` até revisão do grupo de tarefas; não confundir grupo definido com roteiro ou vídeo aprovado.


## Revisão reaberta — 2026-10-01 23:14 -03:00

- Reaberta por transição Todo → In-progress para conferir estado real dos dois grupos, referências via Collector, qualidade das sinopses e gates de edição, sem criar outro grupo ou gastar rota de IA.


## Auditoria de aceite — 2026-10-01 23:20 -03:00

- Runtime consultado por HTTP: grupo 1 fica `draft`, 3 textos disponíveis/3 domínios, sem truncamento e contém janela literal copiada da fonte; não promovido. Grupo 2 fica `defined`, sinopse recente, 4 referências selecionadas/4 domínios; 1 texto marcado truncado. A sinopse tem começo, conflito, consequência e reparação autoral, e não reproduz janela literal de 10 palavras dos textos selecionados.
- UI `historias` exibe origem, estado de texto cortado/desconhecido e ação de editar/desselecionar; grupo 1 demonstra retenção editorial de saída fraca. API preserva só IDs opacos e consulta texto transitoriamente no Collector.
- Testes workflow e seleção de rota: 39 passaram; Ruff nos módulos de grupos passou. Nenhuma nova chamada de modelo nem mutação em dados reais durante essa revisão.
- Grupo vai a `in-review`, aguardando auditoria conjunta com 02a e 02c; status definido não significa roteiro/vídeo aprovado.


## Revisão do grupo — 2026-10-01 23:24 -03:00

- Critérios desta subtarefa rechecados contra runtime atual, API, dados existentes, evidência de execução anterior e testes do fluxo. Sem falha impeditiva; conclusão mantida com a ressalva de que grupo definido/sinopse não equivale a roteiro nem vídeo aprovado.

## Reaberta após auditoria do estado atual — 2026-10-02

- A tarefa havia passado revisão em 01/10, mas a base viva foi alterada depois: o grupo 2 teve fontes desmarcadas/selecionadas novamente e agora está com `synopsis_stale=true`. A sinopse registrada não representa mais exatamente o conjunto atual de referências; não serve como saída atual para roteiro até ser regenerada e revisada.
- Código marca corretamente sinopse obsoleta quando muda a base. Isso é comportamento seguro, não erro do endpoint. O critério de resultado atual não está satisfeito.
- Volta para `in-progress`; próxima ação é atualizar a sinopse pelo fluxo interno e auditar referências/truncamento. Esta auditoria não disparou IA nem alterou dados de produção.

