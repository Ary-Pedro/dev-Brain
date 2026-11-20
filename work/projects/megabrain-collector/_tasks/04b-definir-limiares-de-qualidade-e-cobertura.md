---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]"
id: cl-quality-thresholds-20260929
title: Definir limiares de qualidade e cobertura
type: subtask
status: done
priority: medium
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - quality
  - data
  - freshness
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[04a-amostrar-e-rotular-conhecimento-real|Amostrar e rotular conhecimento real]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T03:36:00-03:00
---

# Definir limiares de qualidade e cobertura

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]

## Resultado esperado

A partir da amostra, definir critérios de aceitação para dados e query por rota/categoria/origem; estabelecer retorno “não sei” quando faltam evidências.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Cada limiar tem unidade/grão, fonte de dado, janela e responsável.
- [x] Query mostra lacuna e `as_of`; freshness não significa verdade.
- [x] Limiar ruim bloqueia expansão de coleta/extractor em vez de ser ocultado por média.

## Proposta baseada na primeira amostra real — 2026-10-02 00:47 -03:00

Os limites abaixo são gates operacionais provisórios; não são estimativa de qualidade global. Amostra 04a tem n=19 propostas, 4 claims aceitos, 3 páginas, 1 avaliador; truncamento histórico desconhecido para 3/3 páginas. Não generalizar `4/4` como precisão de produção.

| Indicador / limiar | Unidade e fonte | Janela / cálculo | Responsável | Ação ao falhar |
|---|---|---|---|---|
| Citação ativa e literal: **100% dos facts aceitos** | Cada claim/evidence; revisão salva + locator + `knowledge_evidence` ativo | Na aceitação e toda consulta | API Collector + revisor humano | Rejeitar candidato; se inconsistente já persistido, bloquear query daquele record e corrigir/revogar vínculo |
| Suporte semântico humano: **≥95%**, amostra estratificada de **≥30 claims**, ao menos 3 origens; nenhuma origem <90% | Claim rotulado `supported/overstated/unsupported`; revisão do texto original | A cada lote antes de aumentar cota/modelo, reavaliar após mudança de prompt/provider | Responsável do projeto + revisor | Pausar expansão do extractor/provedor; relabel e corrigir prompt/policy; 4/4 da amostra inicial ainda não satisfaz tamanho |
| Resposta factual citada: **100% dos records em `answer` têm evidência ativa**; limite tolerado `uncited_records=0` | Response record/citation em `POST /v2/knowledge/query` | Cada consulta | Collector API | `answer=null`/gap para record sem citação; bloquear release se resposta contém record sem citação |
| Evidência inválida salva/aceita: **0 tolerada**; primeira amostra teve 1/19 citação não literal, corretamente rejeitada | Claims/evidências persistidos e propostas revisadas | Cada lote; reporte por origem e modelo | Dono do projeto (Pedro Cézar) + revisor | Não aceitar a proposta inválida; se uma inválida passar, pausar expansão, corrigir validação e repetir amostra |
| Duplicata exata entre claims aceitos: **0**; perto-semântica não recebe auto-merge | Claims por entidade+predicate+objeto+contexto; duplicata semântica via revisão humana | No lote e reconciliação | Collector + revisor | Bloquear registro automático; mandar candidatos ambíguos para revisão |
| `text_truncated`/completude: **100% conhecido** para afirmar texto integral. `unknown` fica explicitamente unknown, nunca false por omissão | Cada material retornado; metadata `text_truncated`, `text_limit`, revisão/hash | Em cada resolução de material; no acervo legado por amostra | API Collector | Mostrar limitação; não tratar trecho desconhecido como texto completo. Hoje amostra não passa este gate: 3/3 desconhecidos |
| Cobertura de query: **não existe meta de recall** até haver gold set. Exigir envelope com `as_of`, citations/coverage/gaps; reportar hits/known-query count separado de recall | Resposta por query com conjunto de perguntas rotulado | A cada versão de API; futura avaliação por conjunto adjudicado | Collector + consumidor MegaBrain | Gap/não sei para ausência de evidência; proibir alegação global de cobertura a partir de contagem/fixture |
| Frescor: `as_of` é instante de consulta, não data da fonte. Fonte sem `published_at` tem frescor `unknown`. Em formato factual de notícias, gate futuro: publicação até 24 h e timestamp explícito; esta regra não se aplica a conceito evergreen | `published_at`, `observed_at`, `collected_at`, classe de conteúdo | Por categoria/consulta | Produto + Collector | Marcar desconhecido ou gap; nunca promover `collected_at` a data de publicação |

O reporte 04a mede apenas `4/4` accepted retrievable por query dos sujeitos canônicos (não recall) e `18/19` quotes literais no lote; 4/4 semanticamente suportados é rótulo de um avaliador. A rejeição correta da citação falsa demonstra fail-closed; a presença de 1 citação inválida entre propostas reforça manter rejeição literal estrita.

## Revisão dos critérios — 2026-10-02 00:47 -03:00

- Critérios conferidos: cada limiar apresenta unidade/grão, fonte de dado, janela ou evento de avaliação, responsável e ação diante de falha; query tem envelope `as_of` e gap confirmados em dados reais; threshold ruim pausa expansão, sem médias que escondam origem ruim.
- A matriz separa meta da funcionalidade entregue: regras de query/freshness que ainda não têm implementação não foram alegadas como gates ativos. Frescor de notícias ficou como decisão de formato futuro, não herdado por fatos evergreen.
- Sem findings neste artefato de definição. Implementar/reportar automaticamente estes thresholds permanece fora deste escopo e segue no pai 04c/observabilidade.
- Review aprovado: **done**. Decisão é uma política provisória e explicitamente baseada em amostra pequena; expansão só pode ocorrer após amostra independente conforme o n e gates definidos. Nenhum runtime alterado.
