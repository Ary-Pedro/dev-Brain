---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[p1-—-fechar-integração-real-collector-→-história-e-enriqueci|P1 — Fechar integração real Collector → história e enriquecimento]]"
id: mb-live-integration-smoke-20260929
title: Validar fronteira das APIs em runtime
type: subtask
status: done
priority: high
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - api
  - historias
  - collector
  - e2e
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T23:24:00-03:00
---

# Validar fronteira das APIs em runtime

Project: [[MegaBrain|MegaBrain]]
Parent: [[02-fluxo-real-collector-ate-sinopse|P1 — Fechar integração real Collector → história e enriquecimento]]

## Resultado esperado

Quando as stacks estiverem operacionais, validar readiness, rede Compose externa, autenticação/escopos e chamadas reais do MegaBrain a categorias, catálogo, busca de candidatos e resolução de materiais.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] MegaBrain e Collector respondem health/readiness e a chamada cruzada passa pelo endpoint público da API, não acesso ao banco/arquivo do outro projeto.
- [x] São registrados status HTTP, categoria, IDs opacos, query IDs, paginação e estado de truncamento, sem copiar texto-fonte para banco MegaBrain.
- [x] A evidência antiga de 29/09 não foi tratada como prova; os serviços e a fronteira HTTP foram revalidados em 01/10, com chamadas reais documentadas abaixo.

## Validação real — 2026-10-01 16:44–16:48 -03:00

- Branch `agent/backlog-loop` do MegaBrain (`0bbd191`) em API, Temporal worker e Studio; branch Collector (`b0e6ee3`) na API. `GET /health` MegaBrain 200, `/health/ready` Collector 200, Studio `/historias` e `/integracoes` 200. Rede Compose externa preservada.
- Chamada pública MegaBrain `GET /story-groups/categories` retornou 200 e cinco categorias do Collector; prova rede/autenticação de leitura, não consulta SQL cruzada. Dentro do contêiner da API MegaBrain, cliente de produção consultou catálogo `historias` com `limit=2`: 2 IDs opacos, `next_cursor` presente e query IDs preservados. Resolver um desses IDs retornou 1 item/0 ausentes.
- Busca real de candidatos `stored_only` pelo mesmo cliente: consulta genérica retornou 0 (gap legítimo); `literatura de cordel` retornou 2 IDs e query ID `82335be6-dc9c-4d9c-bbd4-6f1dc168ff63`. Sem busca web nessa validação.
- Banco MegaBrain: grupos 1/2 têm 3/10 vínculos por ID; 0 scripts com `render_spec.source_snapshot`. Tabela de vínculos guarda ID opaco, query ID, seleção e origem; não possui campo de texto-fonte. Respostas com texto foram consumidas só em memória e omitidas desta evidência.
- Cliente Collector autenticado com escopo `read`: categorias 200 (5/40 materiais), catálogo 200 com `limit=3`, `/v2/knowledge/query` 200 e lacuna explícita sem inventar resposta. Fluxo exploratório de coleta não foi exercitado neste gate de fronteira; pertence à tarefa 02b/02c.
- Revisão de código e runtime: fronteira atende critérios desta subtarefa; aguarda revisão do grupo antes de `done`.


## Revalidação iniciada — 2026-10-01 23:12 -03:00

- Reaberta sob o fluxo Todo → In-progress para auditoria final do grupo; revalidar serviços e fronteira HTTP com runtime atual, sem consulta cruzada ao banco.


## Revalidação real — 2026-10-01 23:14 -03:00

- Com Docker atual: MegaBrain `/health` 200, Collector `/health/ready` 200, Studio `/historias` e `/integracoes` 200.
- Proxy real MegaBrain→Collector: `GET /story-groups/categories` 200, 6 categorias; formatos 200, 16 perfis ativos e um formato de vídeo; listagem de grupos 200, 2 grupos. Resposta de categorias obtida via API, sem SQL/cruzamento de arquivos.
- Fila admin Collector em smoke autenticado: pending 0, rejected 8; sem texto-fonte registrado no relatório.
- Evidência antiga já cobre paginação, busca `stored_only` e resolução por cliente real; status vai para `in-review` para revisão de grupo, não `done` isolado.


## Revisão do grupo — 2026-10-01 23:24 -03:00

- Critérios desta subtarefa rechecados contra runtime atual, API, dados existentes, evidência de execução anterior e testes do fluxo. Sem falha impeditiva; conclusão mantida com a ressalva de que grupo definido/sinopse não equivale a roteiro nem vídeo aprovado.
