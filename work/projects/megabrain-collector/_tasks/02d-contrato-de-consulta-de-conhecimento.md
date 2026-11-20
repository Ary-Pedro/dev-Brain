---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]"
id: cl-knowledge-query-contract-20260929
title: Fechar contrato de consulta com evidências, limites e lacunas
type: subtask
status: blocked
priority: high
start: 2026-10-01
due: ""
progress: 75
assignees:
  - "[[pedro cezar]]"
tags:
  - api
  - knowledge
  - provenance
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[02a-validar-endpoints-escopos-e-paginacao|Validar endpoints, auth scopes, paginação e erros]]"
  - "[[03b-materializar-lote-real-com-evidencias|Materializar lote real autorizado com evidências]]"
createdAt: 2026-09-29T13:47:00-03:00
updatedAt: 2026-10-02T01:24:00-03:00
---

# Fechar contrato de consulta de conhecimento

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]

## Resultado esperado

Consolidar o contrato estável de `POST /v2/knowledge/query`: plano determinístico, registros/evidências, limites e `as_of`, lacunas, freshness e erros parciais. Pergunta livre é adapter do mesmo contrato, não fonte para inventar conteúdo.

## Critérios de aceite

- [x] Resposta distingue answer, registros, citações com source/document/revision/locator, limitations, `as_of`, gaps e erros parciais.
- [x] Cobertura/freshness são explícitas; ausência de evidência resulta em gap/“não sei”, sem conclusão inferida.
- [x] Consulta conhecida e lacuna são validadas usando material real auditado; fixtures servem apenas para regressão.
- [ ] Cliente MegaBrain consome leitura com scope correto, paginação e contrato documentado/OpenAPI/Postman alinhados.


## Evidência — 2026-10-01 (commit e3c62af em agent/contract)

- `collector/knowledge_query.py` (reescrito, mantém `answer(question, now=)` e as chaves antigas `answer/as_of/entities/timeline/limitations/gap`): acrescenta `schema_version`, `question`, `citations` (`record_id, evidence_id, document_id, revision_id, locator, relation, source`; l.23), `gaps`, `coverage`, `freshness` (`index_as_of, newest_evidence_at, refresh_pending, stale_record_ids, basis=claims_only, max_age_days`) e `partial_errors` (l.68). `source` vem do journal (`changes.source`); falha dessa consulta vira `partial_errors=[{code:"source_lookup_failed",scope:"citations.source"}]` com HTTP 200, sem texto de driver.
- Regra "não sei": `answer=null` sem entidade, com entidade ambígua, ou sem nenhum registro com citação ativa (`missing_evidence`); registro sem citação ativa nunca entra no `answer` e gera gap `record_without_citation` com os IDs (l.94-107). Sem LLM nem rede.
- Observações/eventos/avaliações são citados via `knowledge_evidence`; claims via `claim_evidence`.
- `tests/test_knowledge_query_contract.py` (6 testes + doc): citação completa (l.34), freshness vencida (l.52), erro parcial (l.63), observação citada e consulta desconhecida = gap (l.70), evidência revogada (l.92), rota exige `read` (collect-only recebe 403) e devolve o mesmo envelope, pergunta vazia 422 (l.106), doc cita todos os campos (l.124). Testes legados `tests/test_knowledge_timeline.py` e `tests/test_knowledge_query_route.py` continuam passando.
- Contrato documentado em `docs/megabrain-integration.md:89` e na `description` OpenAPI da rota; Postman com descrição de escopo/erros.
- Suíte: 477 passed, 26 skipped, 2 failed pré-existentes.

### Bloqueio (critérios 3 e 4 abertos)

- **Critério 3 (consulta conhecida e lacuna com material real auditado):** depende de `cl-real-knowledge-batch-20260929` (03b) — não há lote real materializado e auditado acessível a esta frente; sem runtime/DB real não executei. Fixtures dos testes são só regressão (fictícias), não evidência. Falta: rodar `POST /v2/knowledge/query` com chave `read` contra o banco real depois do lote de 03b, uma pergunta com entidade conhecida e uma sem evidência, e registrar `as_of`, contagens de `coverage` e `gaps` aqui.
- **Critério 4 (cliente MegaBrain consome com scope e paginação corretos):** exige inspecionar/ajustar o cliente MegaBrain (outro repositório). Observação de contrato para o cliente: a rota é `read`, não pagina (resposta única, timeline completa da entidade) — se timelines longas virarem problema, paginar é mudança de contrato a decidir.
- Limitações conhecidas do contrato: `freshness` avalia vencimento só para claims (`basis=claims_only`); a resolução de entidade é por nome canônico contido na pergunta (sem alias/embedding), então perguntas parafraseadas caem em gap `entity_or_evidence_missing`.

## Auditoria do orquestrador — 2026-10-01
Contrato verificado (477 passed; diff de `knowledge_query.py` lido: `answer` nulo sem citação ativa, `record_without_citation`, `partial_errors` para falha de `source`). **Critério 4 não satisfazível hoje:** o cliente MegaBrain (`radar/collector.py`) não possui nenhuma função que chame `POST /v2/knowledge/query` ou `/v2/knowledge/search`; “cliente consome leitura com scope correto e paginação” exige implementar esse consumidor em outra frente (MegaBrain) ou rebaixar o critério. **Critério 3** continua dependendo do lote real de 03b. Permanece `blocked`; contrato do lado Collector está pronto e mesclado em `agent/backlog-loop`.

## Retomada após lote real — 2026-10-02 00:34 -03:00

- Transição aplicada `blocked → todo → in-progress`: dependência de lote real 03b avançou e pode ser revalidada com dados de produção salvos.
- Consulta live com credencial `read` (não admin), para `Internet das Coisas (IoT)`: HTTP 200, `as_of` presente, `coverage.records=2`, `cited_records=2`, `citations=2`, `documents=1`, sem gaps; freshness informou `claims_only`, `max_age_days=30` e `refresh_pending=false`. Duas citações apontaram ao documento e revisão reais materializados pela decisão humana.
- Consulta live de termo inexistente: HTTP 200, `answer=null`, zero records/citações, gap `entity_or_evidence_missing`, cobertura zero e `as_of` presente. Contrato fail-closed com material real validado; primeiro critério operacional completo.
- Critério de cliente MegaBrain ainda aberto: código `/historias` não chama `/v2/knowledge/query`; consome endpoints de pesquisa/blocos. Pesquisa narrativa não deve receber claims estruturados como resposta ficcional sem desenho factual específico. Não alterar agora fluxo narrativo fechado; decidir extensão junto do modo factual de notícias (MegaBrain 05b/05d) e só então definir auth/read, contrato de paginação e UI. Task permanece `in-progress`, não `done`.


## Gate de continuidade — 2026-10-02 01:24 -03:00

- API Collector permanece válida e testada com dados reais; os critérios de resposta e lacuna já foram satisfeitos.
- O único critério restante exige o cliente MegaBrain consumindo leitura `read`, incluindo contrato alinhado. A pesquisa narrativa atual consome materiais de referência e não deve tratar claims factuais como roteiro; modo factual de notícias ainda está em backlog (`MegaBrain/05b-modo-noticias-factuais.md`, `mb-news-mode-20260929`).
- **Status `in-progress → blocked`**: integração é dependência funcional do projeto MegaBrain, não correção pendente no endpoint Collector. Desbloquear após implementar e validar o modo factual e seu consumidor; então testar scope `read`, paginação/limites realmente definidos e docs sincronizados. Não adaptar a história ficcional para consumir claims como fatos nem declarar critério completo sem cliente real.
