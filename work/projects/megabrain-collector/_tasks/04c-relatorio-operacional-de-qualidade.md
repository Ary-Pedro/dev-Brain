---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]"
id: cl-quality-dashboard-20260929
title: Produzir relatório operacional de qualidade do acervo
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
  - "[[04b-definir-limiares-de-qualidade-e-cobertura|Definir limiares de qualidade e cobertura]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T03:36:00-03:00
---

# Produzir relatório operacional de qualidade do acervo

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]

## Resultado esperado

Consolidar consultas de diagnóstico não destrutivas: frescor, volume por status, distribuição de fonte, documentos sem extração, rejeições e atraso das filas.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Relatório deriva de banco atual em modo read-only e identifica horário/versão/filtros.
- [x] Exclui conteúdo sensível/segredos e distingue active, candidate, rejected, stale e unknown.
- [x] Métrica de operação não confunde material salvo com conhecimento aceito.

## Snapshot read-only do runtime — 2026-10-02 00:53 -03:00

- Origem: PostgreSQL atual do Collector via conexão interna ao container `source-collector-source-collector-1`; sessão em `default_transaction_read_only=on`. Nenhum texto-fonte ou credencial foi exportado. A única leitura de payload foi parsear metadados de publicação/aviso, sem registrar o corpo.
- API `/health/ready`: HTTP 200. Imagem `source-collector:local`, image ID `sha256:8ed12c26e60949224cbee9ea23670b8a31d081353c72f3fefa4271d4e0c55b5a`; snapshot do banco sem filtro temporal, agregado por tabelas e status conforme abaixo.
- **Pesquisa salva (não equivale a conhecimento):** `research_materials=51`, seis categorias, 41 hosts/domínios distintos; categorias: `historias=19`, `noticias=12`, `enquete=8`, `novela_tropos=7`, `fabula=3`, `documentacao=2`. Sinal de truncamento: `true=1`, `false=30`, `NULL/unknown=20`. Query runs: 31 (`combined=9`, `exploratory_only=6`, `stored_only=7`, `legacy=9`).
- **Journal/outbox:** `changes=3150` rows, `3145` documentos distintos e `3150` revisões distintas. Última revisão por documento: `published_at` conhecido em 28/3145; desconhecido em 3117 (99,1%). `publication_date_unknown` consta em 3116 documentos. Outbox: 3150 `completed`; isso mede processamento do evento e **não** significa claims/fatos aceitos.
- **Conhecimento estruturado:** 7 entidades, 4 claims não redacted, 4 evidências ativas, 0 claims redacted, 0 evidências revogadas, 0 observations, 0 events, 0 assessments, 0 claim relations/event participants. Revisões: 4 accepted + 15 rejected, 0 pendentes. Extrações: 3150 `rule/completed`; LLM `custom/completed=2`, `groq/completed=1`, `groq/failed=3`. Refresh queue vazia.
- Estados separados: **active facts=4**, candidatos pendentes=0, rejected=15. No gate de frescor da API, 3 consultas a sujeitos conhecidos retornaram `stale_record_ids=[]` e `refresh_pending=false`; isso é só o critério interno de `claims_only`/30 dias para quatro claims recém-revisados, não comprova atualidade editorial das fontes.
- Limite importante: taxa de claims por material não mede precisão/cobertura; fontes são unidades diferentes e claims aceitos dependem de decisão humana. `completed` de outbox, volume de materiais e número de query runs não são fatos nem acurácia.

### Leitura operacional

1. Coleção é muito maior que o acervo factual estruturado: 51 materiais de pesquisa e 3145 documentos no journal versus só 4 claims aceitos. São pipelines/grãos distintos; não há métrica válida de conversão entre esses números.
2. Frescor permanece majoritariamente desconhecido: quase todos os documentos não têm `published_at`; `collected_at`/`observed_at` não substituem publicação. Para notícia factual isso bloqueia alegações de atualidade.
3. Completeness flag está ausente em 20 materiais legados; dados devem continuar `unknown`, não serem tratados como completos. O item truncado positivo é exibido separado.
4. Extração em massa anterior por regra completou 3150 tentativas, mas só um lote LLM recente e revisado gerou claims; volume de runs é telemetria operacional, não qualidade de conhecimento.

Filtros utilizados: nenhum filtro de categoria/status temporal para as contagens de inventário; métricas usam somente `active` (`redacted_at IS NULL`, `revoked_at IS NULL`) quando o nome está assim indicado. Candidatos e rejeições contam todas as decisões imutáveis; candidatos pendentes contam `review IS NULL`. `stale` é somente a resposta live de três queries, não classificação global. Categorias/statuses foram agrupados sem expor conteúdo de materiais.

## Review — 2026-10-02 00:53 -03:00

- Revisão independente de artefato/critério: snapshot veio de consultas PostgreSQL read-only e API read com auth; não contém texto de fonte, token, prompt nem segredos. Timestamp, image ID, agregações e filtros estão anotados.
- Active/candidate/rejected/stale/unknown estão separados; `stale=0` limitado às três queries vivas e basis 30d não foi confundido com data editorial. `unknown` foi contabilizado sem converter nulidade em false. Materiais, journal/outbox e conhecimento têm grãos separados.
- Resultado: os três critérios deste relatório foram atendidos; nenhum finding bloqueia o artefato. Os dados mostram riscos reais de frescor/completude, não acurácia geral.
- Review aprovado: **done**. Este é snapshot operacional pontual; não é dashboard contínuo. Automação/alertas e remediação de frescor/truncamento continuam em tarefas próprias.


## Snapshot live segmentado — 2026-10-02 03:33 -03:00

- PostgreSQL do Collector consultado em transação `READ ONLY`; sem acesso a texto-fonte. Filtro: `research_materials.status='available'`; agregação por categoria, provider e host registrado na URL. 12 materiais ativos, todos SearXNG e 12 hosts distintos.
- Integralidade por categoria: `enquete` 2 (false=0, true=0, unknown=2); `historias` 3 (false=2, true=0, unknown=1); `noticias` 7 (false=6, true=1, unknown=0). Total: false=8, true=1, unknown=3. Unknown preservado; não tratado como completo.
- Frescor observável é `collected_at`, não idade editorial: materiais ativos foram coletados entre 28/09 e 01/10/2026. Esse campo não permite inferir quando a publicação ocorreu.
- Separado do pipeline de conhecimento factual: quatro claims ativos têm quatro links de evidência, todos de `changes.source='web'`; nenhum campo relaciona essas evidências à categoria/ID de um material narrativo. Portanto, source/category cross-pipeline fica explicitamente **unknown/not-defined**, não estimado por URL ou texto.
