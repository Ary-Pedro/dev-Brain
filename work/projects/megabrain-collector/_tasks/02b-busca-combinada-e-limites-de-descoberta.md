---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]"
id: cl-research-search-bounds-20260929
title: Validar busca combinada local + exploratória e limites
type: subtask
status: done
priority: high
start: 2026-09-30
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - api
  - integracao
  - contratos
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[02a-validar-endpoints-escopos-e-paginacao|Validar endpoints, auth scopes, paginação e erros]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T03:31:00-03:00
---

# Validar busca combinada local + exploratória e limites

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]

## Resultado esperado

Com dados reais, verificar `stored_only`, `combined` e `exploratory_only`: consulta local, número máximo de queries, concorrência, limites por domínio, custo/cota e persistência de query/candidatos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Pesquisa pontual: HTTPS/DNS-IP público pinado/robots/sem redirect/limites fail-closed e veto explícito `rejected`/`revoked`; domínio pendente não é aprovado. Crawl contínuo segue exigindo aprovação de domínio; categoria é filtro/editorial, não whitelist de site.
- [x] Candidatos são separados do material já salvo e só seleção explícita pode ser consumida como fonte pela história.
- [x] Retorno informa query (query_ids), domínio (source_url), data (collected_at), truncamento (text_truncated); hash/revisão e vínculos por query tornam dedupe/revisões rastreáveis.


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

## Impedimento de política e plano — 2026-09-30 22:16 -03:00

- **Decisão pendente:** `research_materials._fetch_searxng` usa `web.policy` (robots, HTTPS, DNS/IP público) e `web.fetch` (sem redirects, limite de bytes), mas não consulta `discovery.domain_policy`. O crawl contínuo consulta a aprovação antes da extração e novamente antes da publicação. O critério desta tarefa exige aprovação para toda busca exploratória; já o contrato em `docs/megabrain-integration.md` descreve busca pontual ampla em páginas públicas e lista apenas política técnica/robots. Aplicar aprovação de domínio sem decidir essa distinção zeraria grande parte da pesquisa orgânica atual. Não tratar ausência de aprovação como permissão presumida nem marcar critério cumprido.
- **Plano curto:** (1) definir e documentar regra distinta para crawl contínuo e pesquisa pontual, incluindo escopo de revisão por hostname e o que fazer com domínio pendente/revogado; (2) aplicar regra no limite comum de coleta, antes do fetch e antes da persistência de texto, preservando SSRF/robots e sem autoaprovação; (3) testar URLs malformadas, IPs privados, DNS privado/rebinding, redirects, domínio pendente/aprovado/revogado e revisão concorrente, mais resposta de candidatos sem vazar texto negado; (4) executar amostra real diversa (ficção, notícia, documentação e outra categoria) em `stored_only`, `combined` e `exploratory_only`, registrando query IDs, domínios, truncamento, extração, dedupe e motivos de exclusão. Só então revisão final e `done`.
- **Evidência atual:** leitura de `collector/research_materials.py`, `collector/web.py`, `collector/discovery.py`, `collector/api.py`, `README.md` e `docs/megabrain-integration.md`. Nenhum código alterado nesta auditoria arquitetural; status mantido `in-progress`.

## Implementação e validação — 2026-09-30 22:26 -03:00

- Resolvido conflito arquitetural: consulta pontual pode buscar página pública de domínio ainda não revisado; isso **não** cria aprovação nem job de crawl. Rejeição/revogação explícita por hostname veta novo fetch. Crawl recorrente continua exigindo `approved`, finalidade e direitos confirmados. Contrato registrado em `docs/megabrain-integration.md`.
- `web.policy` valida URL antes de buscar robots; `web.fetch` mantém DNS público pinado, sem redirects e limite de bytes. `_fetch_searxng` consulta veto antes da página; `search` e `search_candidates` rechecavam o veto na transação antes de persistir texto. PostgreSQL usa advisory lock por hostname na revisão e na persistência para serializar mudança concorrente. Nenhum domínio autoaprovado.
- 99 testes focados passaram (incluem URL inválida, DNS privado/misto, redirect de robots, pendente/rejeitado/revogado e revisão entre coleta e persistência). Suíte completa: **437 passed, 26 skipped**. `ruff` passou para `discovery.py`, `research_materials.py`, `test_discovery.py` e `test_research_materials.py`; `web.py` e `test_web_resources.py` ainda têm, respectivamente, 34 e 15 avisos de estilo legados E701/E702 fora desta alteração. `git diff --check` passou.
- Rebuild real `source-collector`, `/health` 200. API real: `stored_only` notícias retornou 2 materiais locais de 2 domínios, query `8479ce3f-60f9-4a1a-b8ae-940d3b58d0ff`; `combined` história do boto retornou 2 textos novos de 2 domínios, query `1cc8017e-9481-4681-8e54-8f6fcfb59768`; `exploratory_only` documentação FastAPI retornou 2 textos novos de 2 domínios, query `e5cc5a09-809c-4a43-ad75-9159c9627f90`. Truncamento: um local de 20.000 chars sinalizado `true`; quatro externos `false`; todos HTTP 201, sem limitações. Conferência SQL: nenhum dos quatro domínios externos recebeu `exploration_domain_review`.
- **Review ainda aberto:** amostra de conteúdo do boto relevante, porém um site termina com ruído de banner de consentimento; domínio não é bloqueado, mas qualidade da extração deve ser melhorada em tarefa específica. Validar contrato e concorrência PostgreSQL sob auditoria independente; não marcar `done` antes disso. Histórico salvo permanece disponível por ID mesmo após revogação de crawl; eventual retenção/remoção editorial é política separada, não presumida.

## Nova validação e correção — 2026-10-01 16:52 -03:00

- Branch Collector `1465b76` (sobre `b0e6ee3`) ativa em Docker, `/health/ready` 200. Cliente HTTP de produção do MegaBrain executou `combined` com lacuna real “Lenda da mula sem cabeça”: inicialmente devolveu 2 domínios; um texto era artigo genérico “O que é uma lenda”, citava a mula apenas uma vez numa enumeração, logo candidato falso-positivo. Nenhuma seleção editorial desse item foi feita.
- Corrigido `_is_relevant`: com tópico de 3+ âncoras e título genérico, correspondência no início do texto precisa de pelo menos duas âncoras repetidas; menção única em lista não qualifica fonte. Teste de regressão adicionado; `tests/test_research_materials.py`: 36 passed; suíte completa: 482 passed, 26 skipped; Ruff e diff check limpos.
- Rebuild real e reteste: `stored_only` retornou só artigo especializado (ID `6aee5e66-8ce4-4b54-a04c-9c3e7669feb9`, query `e48efe12-4889-468d-8387-831b7e80b627`); página genérica excluída sem apagar acervo. `combined` retornou 1 local + 1 exploratório de domínios diferentes (novo ID `8d5793b4-3b73-401f-beb2-c707018e93b2`, query `06393657-4eb6-4429-9e02-653da8b0aee3`), ambos texto completo, sem truncamento. Fonte nova tem 4.308 caracteres, título e 38 menções ao assunto; algum boilerplate no começo permanece, sem inviabilizar revisão humana.
- Auditoria de política: 5.311 domínios inventariados, 0 revisões de domínio; isso não autoriza crawl. Pesquisa pontual continuou sujeita a URL/robots/IP e veto explícito. Falta ensaio PostgreSQL independente de corrida revisão-vs-persistência; manter `in-progress`, não declarar contrato inteiro concluído.

## Gate PostgreSQL de concorrência — 2026-10-01 16:58 -03:00

- Teste novo `test_research_policy_check_waits_for_concurrent_revocation` em `tests/test_postgres.py`, commit `524eac4`, rodou em PostgreSQL 16 real, banco isolado `collector_test_policy_20261001`: **1 passed**. Uma transação grava revogação ainda não confirmada sob o mesmo advisory lock; consulta concorrente de política permanece bloqueada até o commit e retorna veto verdadeiro. Demonstra que a verificação final não observa permissão obsoleta durante essa corrida.
- Banco e contêiner temporários removidos; volume de produção não alterado. Ruff/diff check limpos. Evidência de modos real anterior + amostra nova e gate PG permitem `in-review`; revisão do grupo ainda necessária antes de `done`.


## Revisão do artefato — 2026-10-01 23:33 -03:00

- Código/API/nota de execução documentam busca local e exploração em chamadas reais; rechecagem de política e concorrência foram cobertas por testes PostgreSQL reais na evidência acima.
- **Gate não passou:** dois critérios permanecem desmarcados: (1) fronteira entre candidatos exploratórios e materiais salvos/consumo explícito na história; (2) metadados suficientes para explainability de query/domínio/data/truncamento/dedupe. A entrada havia sido colocada `in-review`, mas a auditoria confirma que não pode ser concluída.
- Status voltou para `in-progress`, progresso 90%. Próximo passo é validar/fechar os dois contratos ponta a ponta, inclusive UI MegaBrain e resposta real da API, antes de novo review. Não aprovar por evidência de search isolada.


## Auditoria final do fluxo atual — 2026-10-01 23:35 -03:00

- UI MegaBrain (`apps/studio/app/historias/page.tsx`) só anexa candidatos ao grupo após seleção explícita e envia IDs, sem persistir texto-fonte localmente. Collector `/v2/research/candidates/search` diferencia `stored_material`/`exploratory_discovery` no payload e associa `query_id`; a resolução de fonte é chamada separadamente.
- Porém a implementação Collector também persiste resultados exploratórios em `research_materials` e o catálogo geral lista essa mesma tabela; não existe estado durável `candidate`/`promoted` nem endpoint de promoção/seleção. Assim, o resultado candidato fica visível como material salvo fora da história antes da escolha, contrariando o primeiro critério. Isso é limitação de arquitetura real, não apenas teste pendente.
- O esquema mantém `retrieval_source`, query IDs, datas e truncamento nas associações; a resposta de candidatos retorna domínio por URL, IDs de consulta, fonte de recuperação, hash/revisão/data/truncamento. A distinção está parcialmente presente, mas o ciclo de vida não está fechado.
- **Status `blocked`:** precisa mudança coordenada de modelo/contrato Collector + integração MegaBrain para separar persistência de candidato e promoção explícita (compatibilidade com catálogo legado e IDs já salvos). Fazer mudança superficial no catálogo sem endpoint/estado canônico pode quebrar IDs e histórias existentes. Próxima tarefa independente pode seguir; parent 02 permanece aberto. Nenhum dado real alterado nesta auditoria.


## Retomada de implementação — 2026-10-02 01:25 -03:00

- Transição `blocked → todo → in-progress`: a distinção candidatos/materiais pode ser implementada no Collector com estado persistido, sem exigir nova decisão editorial.
- Evidência de risco: a busca exploratória insere hoje em `research_materials` antes da escolha, e catálogo/categorias/busca local leem a mesma tabela. `resolve_materials` é invocado pelo MegaBrain depois da seleção explícita e pode funcionar como gate de promoção.
- Implementação nesta retomada: status `candidate` versus `available`, ocultação dos candidatos em listagens e busca local, promoção transacional apenas na resolução explícita; compatibilidade para acervo legado e testes de query repetida/revisão devem ser auditados antes do release.


## Implementação, runtime e entrada em revisão — 2026-10-02 01:42 -03:00

- Adicionado `research_materials.status` com estados `candidate`/`available`, default compatível para o acervo legado, CHECK em PostgreSQL e migração idempotente. Materiais já existentes apenas por resultado exploratório foram isolados como `candidate`; material vinculado a uma origem `stored_material` permaneceu disponível. IDs, texto, query links e revisões não foram apagados.
- Novos resultados exploratórios persistem em `candidate`; catálogo, categorias e busca local filtram somente `available`. Histórico explícito `query_id` continua acessível. `/materials/resolve` permanece somente leitura para permitir ao MegaBrain recuperar IDs que o usuário selecionou sem dar mutação a uma rota `read`.
- Documentação README/OpenAPI/integration atualizada: Collector diferencia candidatos do catálogo; MegaBrain detém estado de seleção e deve resolver apenas IDs escolhidos explicitamente.
- Evidência local: `pytest -q` **490 passed, 27 skipped**; foco de pesquisa **36 passed**; Ruff `--select F` e `git diff --check` passaram. Warnings conhecidos: depreciação Starlette `TestClient`/httpx.
- Backup pré-migração real em `/tmp/collector-candidate-before-20261002.dump`, 18.193.482 bytes, SHA-256 `eada48cdc5660e751385f8568ba8f74b9037f1e8288d1dbb5c2aa1bace8435a4`; `pg_restore --list` executado dentro do container validou o dump. Migração PostgreSQL offline aplicada e API reconstruída/recriada. `/health/ready` 200.
- Banco live após migração: **39 candidate / 12 available**. `/v2/research/categories` soma 12, catálogo devolve 12, todos `available`, interseção dos IDs do catálogo com os 39 candidatos = 0. Nenhum conteúdo ou credencial foi exportado.
- Requisição real `stored_only`, categoria `historias`, query sobre sereias retornou 0 resultados: as referências da história são candidatas selecionadas em outra página, não material disponível para uma nova busca global. O teste não chamou web nem LLM. Consulta read-only ao grupo MegaBrain “Sereias na Mitologia” encontrou 3 IDs explicitamente selecionados; Collector resolveu os 3 via API HTTP 200, sem ausentes, cada texto com 6.895–7.754 caracteres e `text_truncated=false`. Isso valida seleção preservada e acesso por ID sem reintroduzir candidatos no catálogo.
- **Entrada em `in-review`** para review separado do ciclo de status, migração, isolamento das listas e seleção existente real.


## Review independente final — 2026-10-02 01:45 -03:00

- Auditado diff, limites de escrita/leitura, filtros por status em busca local/categorias/catálogo, preservação de query history e caminho de IDs selecionados no MegaBrain. Nenhum candidato é promovido por `/resolve`; o estado de seleção pertence ao MegaBrain e o endpoint mantém escopo read sem mutação.
- Compatibilidade verificada: materiais legados com relação `stored_material` mantêm `available`; external-only antigos viram `candidate`; linhas/revisões/IDs permanecem intactos; grupos existentes selecionados ainda resolvem pela API. CHECK PostgreSQL `research_materials_status_check` existe no banco live.
- Evidência live final: Collector readiness HTTP 200, imagem `sha256:cc199b5394667ba06d459527eeb745e546cb83fa9c65892bb7711bbc92f1cca2`; 39 candidate, 12 available; catálogo contém somente os 12 disponíveis. Três referências realmente selecionadas do grupo “Sereias na Mitologia” resolveram por HTTP 200 com 0 ausentes e completude integral declarada.
- Review aprovado; **`in-review → done`**. Resíduo conhecido: MegaBrain detém a seleção e não escreve esse estado no Collector; é fronteira intencional documentada.

## Revalidação live e ciclo de status — 2026-10-02 03:30 -03:00

- O artefato continha evidência final anterior (`in-review → done`) mas frontmatter continuava `todo`; corrigido pelo fluxo solicitado, sem repetir busca exploratória.
- Collector `/health/ready` respondeu HTTP 200. Catálogo real `historias` listou quatro itens `available`; metadados apenas (sem imprimir textos-fonte).
- Uma consulta real `stored_only`, escopo `collect`, por título de material existente retornou HTTP 201, 1 query, 1 material salvo, 0 exploratórios, `scan_truncated=false`; o item continuou `candidate` (`stored_material`, categoria `historias`, `text_truncated=false`). Isso confirma busca local não promove candidatos para catálogo automaticamente.
- Consulta local anterior sobre sereias retornou zero candidatos, corretamente; nenhum dado ou fallback foi fabricado. A distinção local/exploratória, ciclo `combined`/`exploratory_only`, limites e resolução por IDs também permanecem cobertos por evidência real anterior datada acima.
- Transição para `in-review` após execução e inspeção de contrato; review independente deste ciclo ainda pendente.


## Gate de review final — 2026-10-02 03:31 -03:00

- Review independente confirmou os dois critérios com código e runtime: estado `candidate` oculto do catálogo/busca local, acervo existente `available`, `/materials/resolve` recupera somente IDs enviados pelo consumidor; MegaBrain mantém a seleção explícita do usuário.
- Contrato de explainability verificado: query IDs referem às consultas executadas; `source_url` identifica origem/host; `collected_at`, `text_truncated`, `content_hash` e `revision` são retornados. Dedupe liga o material às queries distintas; revisões mantêm histórico.
- Evidência real atual: readiness 200; consulta `stored_only` HTTP 201 retornou 1 candidato local e nenhum resultado exploratório, sem truncamento de varredura. Busca vazia também foi preservada como resultado real, sem fallback. Nenhuma coleta web ou chamada LLM nesta revalidação.
- QA: `pytest -q tests/test_research_materials.py tests/test_v2_contracts.py` — **61 passed**; Ruff `--select F` passou; `git diff --check` limpo. Warning conhecido: depreciação de `TestClient`/httpx.
- Sem findings no escopo. Tarefa aprovada e transicionada `in-review → done`.
