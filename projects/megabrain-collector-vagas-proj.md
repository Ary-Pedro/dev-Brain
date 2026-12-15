---
type: project
project: megabrain-collector-vagas
scope: megabrain-collector-vagas
repo_path: D:/Usuarios/KzAryan/Documents/programar/megabrain-collector-vagas
stack: [Python, FastAPI, PostgreSQL, SearXNG]
brain_policy: dev-brain
write_policy: dev-brain-only
status: planning
token_weight: baixo
graph_nodes: 1251
graph_edges: 3654
source: ai
audience: both
confidence: high
last_verified: 2026-12-14
token_policy: summary-first
tags: [project, vagas, collector]
operational_project: '[[work/projects/megabrain-collector/megabrain-collector]]'
up: '[[00-index]]'
---

# megabrain-collector-vagas — card vivo

<!-- @generated:start -->
## Objetivo
Automatizar buscas de vagas do relatório fornecido, com coleta em lotes, proveniência, triagem, deduplicação, interface, datas de coleta/candidatura e Excel semelhante ao checkpoint de referência.

## Estado verificado
Branch local `megabrain-collector-vagas`, base 513030c5a1056a26dd3d912c76d22178c24e0acf. T01 adicionou fallbacks DEV locais ao Compose e um `.env` ignorado com segredos aleatórios (valores não registrados); `config --quiet` e builds Docker foram validados historicamente. `scripts/setup-docker.ps1` também teve execução registrada com exit code 0 e readiness HTTP 200; essa evidência é histórica e T170.1 relata instabilidade atual/intermitente do Docker CLI/WSL, sem causa determinada. DT-01 segue pendente: backup/restore/rollback e comparação de contagens/invariantes não foram ensaiados. O código instala `postgres.sql` e migrações no startup e falha se o backend obrigatório estiver ausente. T02 tem schemas e projeção de vagas em `collector/vacancies.py`; recoleta registra before/after e preserva candidatura/triagem. T04 tem gerador de consultas, API/prévia, runner e persistência; A129-01.3 mantém disponibilidade/relevância por engine sem confirmação, e T16 ainda não possui vaga pública positiva validada de ponta a ponta. O Compose padrão inclui PostgreSQL, schema-init, SearXNG, API, dashboard e browser isolado; README orienta `docker compose up --build`, e o dashboard atua como interface/proxy da API central. XLSX de referência possui Resumo/Vagas/Buscas e 188 registros (43/44/101); estas contagens são do checkpoint, não vagas revalidadas.

## Como consultar
1. Plano vigente no checkout: `PLANEJAMENTO-VAGAS.md`, execução em `TODO-vagas.md`.
2. Pontos existentes: SearXNGSearchGateway e filtro por domínio em discovery.py; leitura pontual em research_materials.py; web.policy/fetch; storage/auth/dashboard.
3. Grafo próprio: `graph/megabrain-collector-vagas/graph.json` e `GRAPH_REPORT.md`. 82 arquivos Python, 1.251 nós/3.654 arestas; extração estrutural local sem LLM, docs não incluídos. Grafo antigo MegaBrain preservado.

## Próxima ação
Resolver o diagnóstico externo do Docker CLI/WSL em T170.1 sem afetar outros projetos; com CLI estável, concluir DT-01 em destino isolado com backup/restore e comparação de contagens/invariantes. Obter uma vaga pública positiva para fechar T16 com fetch, evidência, parser, API e XLSX. Não declarar coleta funcional nem readiness atual a partir de respostas históricas. ETL/Drive/Flow são etapas posteriores do usuário.
<!-- @generated:end -->

<!-- @user:start -->

## Atualizacao verificada ? T171 (2026-12-11)

O parser classifica nove areas e usa 167 tags canonicas com aliases exatos/erros comuns; stack nao e inferida pelo nome da empresa, e tecnologias listadas ficam em tags especificas sem criar tag-base redundante. Dashboard/API filtram por area, stack e duplicata; JSON v2 adiciona area e vinculo de duplicata, mantendo v1. Build restrito de API/dashboard e health/readiness passaram; filtro de area+stack e detalhe JSON v2 responderam HTTP 200 sobre dados existentes, sem iniciar coleta. PostgreSQL/SearXNG/browser e volumes foram preservados. Sem cliente LLM injetado no parser/pesquisa de empresa, contexto externo da empresa fica desconhecido. Aceite de vaga publica positiva e XLSX preenchido continua aberto; fonte: checkout `megabrain-collector-vagas/TODO-vagas.md`, T171/T16.


Rebuild final apos revisao das regex (2026-12-11): 167 tags, 131 termos do mapa e 10 cenarios de area passaram self-check; JSON v2 individual e filtro area+stack responderam HTTP 200. Sem coleta nova; JSON/XLSX de uma vaga positiva validada ainda pendente no T171.7/T16.

## Atualizacao de evidencias operacionais — 2026-12-11

T02: o GET do run `f3b4bb96-b34b-480b-ab41-a840bafc9b3c` antes e depois do restart isolado de `source-collector` preservou `completed`, timestamps e `hit_count=10`; a API informou backend PostgreSQL e SELECT direto confirmou a linha. Antes do restart havia 34 runs, nenhum queued/running e zero leases ativos. Isso valida persistencia do run, nao publicacao/revogacao.

T169.8: GET JSON v2 e XLSX do mesmo run retornaram duas linhas pendentes e nenhuma vaga valida; o XLSX teve duas linhas marcadas para validacao do usuario e abas Resumo/Vagas/Buscas/Contatos/Contexto empresa. Este recorte nao fecha o fluxo positivo, candidatura aplicada, imagem ou os demais fluxos.

T06/T10: o codigo de fetch classifica 4xx/429 como terminal e limita falhas transitorias comuns a tres tentativas, mas os cinco hits conhecidos foram bloqueados manualmente apos 235 tentativas historicas; isso nao prova o guard novo nem uma resposta 429 real. Apos rebuild, os GETs read-only `/` e `/health` do dashboard foram HTTP 200 e o HTML servido incluiu contagens de consulta/fetch; polling/interacao no browser nao foi exercitado. Nenhuma suite automatizada ou CI foi executada nesta etapa; gates de release seguem no TODO.

## Checkpoint verificado - 2026-12-13

TODO no checkout: 757 caixas, 622 [x], 135 [ ]. Corrigi filtros apos redaction para nao manter a relacao `duplicate_of`; o XLSX agora filtra agregados da aba Buscas por IDs cujos documentos foram revogados/expiraram. QA independente aprovou a regra por owner/run e a migracao aditiva `vacancy-access-provenance-v2` foi instalada/verificada. `docker compose up --build -d source-collector` e schema-init terminaram 0; o XLSX gerado do PostgreSQL abriu em memoria com 5 abas, 191 vagas e 83 linhas de busca. GETs locais da API/dashboard retornaram 200 e os servicos ficaram healthy na verificacao final. Houve fast shutdowns administrativos transitivos de PostgreSQL sem OOM; os eventos retidos nao identificaram autoria.

Sem nova raspagem, sem run, sem login e sem push. O gate de vaga publica positiva continua aberto; o XLSX original ainda nao esta no checkout/Downloads. DT-01.3.3 requer matriz de reconciliacao por tabela e decisao de autoridade/filas/segredos antes de mudar `collector.recovery`.


## Retomada verificada - 2026-12-13

- TODO atual: 834 caixas, 703 concluidas e 131 abertas. T171.4.3 canonicaliza aliases de stack apenas quando a entrada inteira corresponde a uma tecnologia; lista, JSON e XLSX usam o filtro compartilhado. T169.8.30 corrige o lifecycle estatico do harness: persiste a captura sanitizada antes do teardown e fecha browser/contexto em finally; QA PASS. A ressalva do fallback JSON quando o PNG ja existe permanece documentada.
- `docs/ARCHITECTURE.md` foi alinhado aos serializers em `collector/vacancies.py`, ao engine na chave de cache diagnostica e ao preflight `/api/health/ready`; tabela de rotas e links foram revisados.
- GETs atuais de 2026-12-13 responderam 200 para API readiness, dashboard health e home. `docker compose ps` via funcao PowerShell/WSL nao retornou em ~20 s; o cliente foi interrompido, sem lifecycle de container. Inventario owner-scoped: 190 registros, 87 validos, 103 pendentes, 188 importados e 2 nao importados; nenhum dos nao importados estava validado/elegivel para export positivo. Historico de 45 runs: Bing teve `observed`/`unknown`; DuckDuckGo, Qwant e Yahoo tiveram observacao `unresponsive`; nenhum run novo foi iniciado.
- Nenhuma vaga publica positiva com fetch completo e JSON/XLSX preenchidos foi validada. T169.8/T16/T175.3 e outros gates operacionais seguem abertos. A branch `megabrain-collector-vagas` nao tem upstream e o worktree tem alteracoes staged, unstaged e untracked amplas; T12.571 exige auditoria seletiva antes do commit/push. Nenhum commit/push nesta rodada.


## Preflight e release - 2026-12-13

- Preflight por GET: API ready e dashboard/proxy responderam 200; inventario atual teve 10 dominios (9 aprovados, 1 rejeitado), nove acessos `unknown`, um HTTP 200 publico em Gupy, nenhum `login_required`, `credential_eligible` ou credencial armazenada. Nenhuma busca, run, fetch ou login foi iniciado.
- Hist?rico de runs: 45 totais; entre 20 recentes, Bing `observed`/`unknown`, DuckDuckGo/Qwant/Yahoo `unresponsive` em uma observacao por engine. Sem novo run; isso nao comprova ausencia ou cobertura.
- T169.8.30 foi implementada e aprovada estaticamente: screenshot sanitizado antes do teardown, summary fallback e fechamento garantido; self-check fake/py_compile/diff-check passaram. O aceite macro Playwright/runtime permanece aberto.
- Release: `origin`/branch nao tem upstream, e o worktree amplo tem staged/unstaged/untracked. Os exports XLSX staged contem contatos profissionais potencialmente identificaveis e screenshots untracked revelam parametros de busca; manter fora de push ate auditoria seletiva/redacao. T12.571 aberta; nenhum Git write.
- Preflight Docker: GETs 200 nao provam estado/estabilidade dos containers; `docker compose ps` travou pelo wrapper WSL e somente o processo cliente foi interrompido.


## Protecao dos artefatos locais - 2026-12-13

- `.gitignore` agora exclui `/exports/` e `/artifacts/`; os tres XLSX staged foram removidos somente do indice e permanecem no disco. `git ls-files` nao encontra arquivos versionados nessas pastas; `git check-ignore` confirmou as regras. Capturas e exports ficam locais para uso operacional/Drive, nao entram em push sem revisao/redacao.
- A origem Git sanitizada e `github.com/Ary-Pedro/megabrain-collector`, o repositorio original indicado pelo usuario; visibilidade/acesso remoto nao foram verificados. T12.571 continua aberta para auditoria seletiva/commit/push autorizado.
- Preflight owner-scoped atual: 10 dominios, 9 aprovados, 1 rejeitado; 9 observacoes unknown, 1 HTTP 200 publico em Gupy; zero login_required ou credenciais salvas. Nao houve busca nem coleta nesta verificacao.
- 2026-12-14: serializer e schemas JSON v1/v2 corrigidos para preservar imports `applied` com `applied_at` desconhecido como `aplicada`/`data_candidatura=null`, conforme §4 do plano. Rebuild Docker saudável; 43 registros passaram por cada export JSON e validação integral do schema correspondente. São dados importados, não coleta pública positiva; TODO 725/856 concluídas, 131 abertas.
- 2026-12-14: consultas com caminho acrescentam operadores `inurl:` por segmento; o gate aceita somente os segmentos do caminho autorizado e mantém queries históricas válidas. Rebuild Docker saudável. Uma busca diagnóstica Bing via UI para `www.linkedin.com/jobs/view` concluiu `zero_results raw=0`, sem hit/fetch; nenhum novo URL foi lido. TODO: 726/857 concluídas, 131 abertas; cobertura e coleta pública positiva seguem sem comprovação.
- 2026-12-14: Google Web entrou no seletor T163 de diagnóstico explícito, mas uma busca aprovada em `www.linkedin.com/jobs/view` retornou `unresponsive`; log SearXNG mostrou HTTP 403/suspensão de 180 s. Desabilitado na metabusca padrão, sem retry; a opção fica apenas para diagnóstico explícito. TODO: 727/858 concluídas, 131 abertas; nenhuma coleta pública positiva comprovada.
- 2026-12-14: GETs autenticados com `local-owner` (190 IDs) e `dt09-owner-b` (1 ID) tiveram sobreposição zero; detalhes cruzados responderam 404 nos dois sentidos. Isso confirma isolamento de list/detail no banco ativo. O gate de URL já lida por outro owner com nova informação e sem refetch continua aberto.


## Continuidade 2026-12-14 ? Lever API e pend?ncia de fetch

No checkout `megabrain-collector-vagas`, branch confirmada pelo root como `megabrain-collector-vagas`. Documentei no `TODO-vagas.md` que a API oficial Lever foi aprovada na UI em escopo `/v0/postings`, e implementei adapter GET-only, pagina??o bounded, filtro de janela temporal e separa??o da policy de `jobs.lever.co`. O dashboard passou a mostrar exemplo de slug e a arquitetura/plano foram alinhados. Rebuild Docker restrito de API/dashboard terminou com containers healthy; readiness e health=200; self-check no container, `py_compile`, `git diff --check` e `docker compose config --quiet` passaram.

Runs pela UI persistiram URLs reais da API (10 hits em 80 brutos; depois 1 novo hit com 15 an?ncios na janela; e outro com 1 hit de 7 an?ncios na janela). Os tr?s candidatos novos chegaram a `fetch_retry_limit` ap?s 3 tentativas, sem `http_status`. Diagn?stico GET-only aprovado no an?ncio CI&T de 30/11 respondeu `text/html`, 732387 bytes; extra??o/parser focal aceitou conte?do p?blico, t?tulo AI Solution Architect Brazil e data forte 2026-11-30, mas deixou abertura/modalidade/localidade/contrato/contato pendentes; o diagn?stico focal n?o persistiu vaga nem documento. A causa do retry do worker n?o est? comprovada. Gate de coleta positiva/evid?ncia/JSON/XLSX permanece aberto; sem reset de tentativas, sem login e sem envio de candidatura. TODO continua 859 caixas: 728 conclu?das, 131 abertas.


## Atualização operacional — 2026-12-14 04:00 BRT

No container `source-collector`, `jobs.lever.co` permaneceu aprovado; `web.policy()` leu robots sem bloqueio e `web.fetch()` retornou HTTP 200, `text/html`, 732387 bytes para URL Lever já persistida. Diagnóstico sem gravação de evidência/export, portanto não fecha o aceite positivo T16.1 nem identifica a causa das falhas anteriores. O logger agora registra tipo/módulo da exceção e status HTTP de fetch, sem texto da mensagem. Rebuild Docker e API readiness 200; 131 tarefas permanecem abertas.


## Coleta positiva ponta a ponta — 2026-12-14 04:26 BRT

Run `14197ba5-0658-4a06-b5e4-50399235d90e` obteve 1 vaga pública Lever sob policy aprovada; fetch concluiu, documento/evidência publicados, JSON v2 e XLSX exportaram o mesmo ID (1 linha; 5 abas), API list/detail/output retornou 200. A vaga `CI&T — Software Architect, Brazil` ficou pendente nos campos sem evidência (contrato, localidade, abertura e contato); 6 evidências e descrição presentes, sem candidatura aplicada. Corrigidos comparação de UUID de lease e SQL de deduplicação com NULL indeterminado. T16.1 fechado; meta/cobertura continuam abertas.


## Lote Lever e filtro de área — 2026-12-14 04:36 BRT

Run `ddf1781f-cef9-4653-b546-4b35ad6851ec` via preset Backend: 45 anúncios mantidos pelo filtro de termos da área, 44 fetches concluídos, 1 duplicado. Os 45 jobs já existiam na base por execuções anteriores; não são 45 novos. Todos seguem pendentes por dados obrigatórios sem evidência; exports JSON v2 e XLSX têm 45 IDs idênticos, workbook com 5 abas. O gateway é GET-only, depende de policy separada da API e página hospedada. A129-01.3 permanece aberta para motores/fontes além de Lever.

<!-- @user:end -->


## Atualiza??o T22 ? 2026-12-10

Runtime observado no Compose `megabrain-collector-vagas`: API pronta em 8021 e SHA runtime de `vacancy_runner.py` igual ao checkout. `gupy.io` foi registrado/aprovado via API com purpose restrito a an?ncios p?blicos ATS; `domain_policy()` confirmou `rights_confirmed=true`. Run ?nico `80fa8f1c-0342-4e73-b030-4b175065964a`, consulta `q-6177c59588b2db4a5b241a0ebf0235d645877d2c`, terminou vazio com `h=1 f=1 d=0 s=0 c=0`; n?o houve URL, fetch ou login. T16 ainda n?o tem amostra real para parser/XLSX preenchido. Evid?ncia detalhada: `.superpowers/sdd/PLANEJAMENTO-VAGAS/task-22-report.md`.

Pr?xima a??o: continuar pend?ncias em `TODO-vagas.md`, priorizando amostra p?blica que permita validar parser/evid?ncias/API/XLSX e recupera??o DT-01. A readiness e a aprova??o Gupy s?o observa??es desta execu??o, n?o garantia permanente de runtime ou cobertura.

## Atualização T24 — 2026-12-10

A tentativa operacional em grupos públicos/indexados do LinkedIn exigiu registrar seed e aprovar `linkedin.com` pelo endpoint administrativo normal; a policy efetiva confirmou `rights_confirmed=true` e purpose restrito a anúncios públicos em `/groups`, uma página/um fetch. Prévia e único run concluíram; query `q-bd1371455233c8400940cd1a3bb8b211e4e56632` retornou zero resultados, `attempts=0`, sem hit/fetch. A nota registrou motores Qwant, Wikidata, Wikipedia e Yahoo indisponíveis; zero resultados não prova ausência nem cobertura. T16 segue pendente para amostra real de vaga e validação de parser/XLSX. Relatório: `task-24-report.md`.

## Atualização T25 — 2026-12-10

Verificação PostgreSQL `READ ONLY` confirmou o cache fresco da página 1 T24, continuação 2, `page_has_more=true` e sem lease ativa; a policy `/groups` continuava aprovada. Um preview e um run apenas: o run `c74ad3a6-98d5-4d0a-a3f9-c49acc77f506` registrou o salto da página 1 cacheada e terminou página 2 com zero resultados/hits (`p2 h=0 f=0 d=0 s=0 c=0`; Qwant/Yahoo indisponíveis). Nenhuma URL/fetch/login; não inferir ausência ou cobertura integral. T16 continua pendente para amostra real, parser e XLSX. Relatório: `task-25-report.md`.

## Atualização T26 — 2026-12-10

Auditoria estática da bridge Journal encontrou e corrigiu bypass no fast path de conteúdo inalterado de `publish_reviewed_hit()`: agora a policy atual, aceitação da revisão e revogação são verificadas antes da associação do hit. Verificados callers de INSERT/UPDATE, `save_hit()` fail-closed, conexão transacional PostgreSQL compartilhada com `journal.publish_in_transaction()`, constraints da tripla e limite SQLite sem alegação de atomicidade cross-store. T02 permanece aberto após o gap material; não houve DB/Docker/rede/testes ou validação operacional de revogação. Relatório: `.superpowers/sdd/PLANEJAMENTO-VAGAS/task-26-report.md`.


## Atualização T27 — 2026-12-10

Auditoria e revisões independentes estáticas da bridge Journal encontraram e corrigiram: bypass no caminho de conteúdo inalterado; risco de colisão de `Resource.id` genérico com IDs de vagas sintéticas `v-` e importadas `i-`; e vínculo `document_id` não canônico. `resources.save()` bloqueia novas configurações `vacancy-*`, permite editar configurações legadas não colidentes, e o Journal genérico recusa publicar IDs que correspondam a vagas existentes. A bridge só permite o `job_id` exato após validar a captura/policy. Revisão final sem findings estáticos.

**Limite:** ainda sem build/runtime para o diff final, sem publicação/revogação concorrente e sem vaga real para validar parser/projeção/XLSX. T02 e T16 continuam abertas. `www.vagas.com.br` aguarda autorização pública explícita e não foi acessado; nenhuma fonte pediu login.

**Incidente de documentação:** o ledger ignorado `progress.md` foi truncado durante uma gravação T27; nenhuma cópia foi encontrada. Foi recriado como reconstrução identificada, baseada em TODO e relatórios; não é cópia literal. Não houve remoção de dados da aplicação.
## Atualização T28 — runtime (2026-12-10)

Compose `megabrain-collector-vagas` no contexto `desktop-linux` foi rebuildado e iniciado com exit 0; API e dashboard publicam somente em loopback nas portas locais 8022 e 8091 por conflito de relay em 8021/8090. Quatro serviços têm health `healthy`; browser está `Up` sem healthcheck. `/health/ready`, `/health`, `/`, e GET proxied de runs retornaram HTTP 200. SHA-256 de `collector/journal.py`, `collector/resources.py` e `collector/vacancies.py` runtime coincide com o checkout. Volumes próprios preservaram nomes e datas de criação. Sem busca nova, testes automatizados ou transação de vaga; T02 e T16 seguem pendentes.

## Atualização T132 — datas do índice e contadores de página (2026-12-10)

O código agora persiste `published_date` do índice separado de coleta/publicação, registra por consulta e página resultados brutos e estimativa, expõe métricas distintas em API/dashboard/Excel e passa ao gateway o restante do limite de hits persistidos. Docker do projeto foi reconstruído; a migração documentada `python -m collector.storage` criou a nova tabela; API, dashboard e readiness ficaram saudáveis. Um run público autorizado de LinkedIn Jobs percorreu duas páginas: `raw=10`, `persisted=0`, página 2 `raw=0`, estimativa ausente. API e Excel confirmaram os mesmos valores e campos. As duas URLs foram rejeitadas por escopo; isso não prova que não existem vagas. Pendentes: amostra com URL elegível, data de índice real, teto positivo, replay/associação entre consultas e isolamento entre proprietários. Relatório: `task-132-report.md`; TODO A129-03 continua aberto.

## Atualização T133 — presets e estado de política (2026-12-10)

A branch agora alinha os caminhos/operadores de busca pública com LinkedIn posts/Jobs/grupos, Instagram, Facebook Groups, X, Telegram `/s`, GitHub issues/discussions e ATS. Prévia autenticada informa estado por fonte; dashboard mostra esses estados e começa com os escopos autorizados. Resultados indexados com caminho pendente podem permanecer como hits com `domain_path_review`; o claim de leitura direta não cria lease para caminho sem aprovação. Rebuild do Compose próprio e readiness `ready`; uma prévia de 13 itens separou fontes aprovadas, LinkedIn Groups `source_path_pending`, Solides `source_review_pending` e `linkedin.com/comments` `rejected_query_scope`. Matriz manual no container confirmou 16 combinações URL/escopo.

**Limite:** não houve coleta nova. Runs reais consultados seguem sem vaga elegível; um teve 10 itens brutos, 0 persistidos após rejeição de escopo, o seguinte 0 bruto, com alguns motores indisponíveis. T16 continua aberta para anúncio real, parser, projeção e XLSX; não inferir cobertura. Relatório `.superpowers/sdd/PLANEJAMENTO-VAGAS/task-133-report.md`.

Continuação da validação T133: o `EXPLAIN` do SELECT real de `_claim_fetch` foi aceito pelo PostgreSQL e o filtro SQL aceitou `/jobs/view/123`, recusando `/groups/123` para policy `/jobs/view`; a consulta por caminho ocorre antes do limite de 50 hits.

## Atualização T134 — sobrebusca e mecanismo de busca (2026-12-10)

Runner ampliado para inspecionar de 10 a 100 candidatos por página (5× o saldo de hits), mantendo `results_per_query` como teto de gravação e expondo no coverage note examinados, fora de escopo, salvos e quota. Um lote público de 12 fontes retornou 120 candidatos brutos e 0 hits; o run específico de LinkedIn examinou dez URLs, todas fora do domínio/caminho e sem fetch. A inspeção mostrou somente Bing contribuindo resultados e filtros `site:` não efetivos nessa resposta; o SearXNG alerta que operadores podem não ser honrados por todos os engines. Evidência: `.superpowers/sdd/PLANEJAMENTO-VAGAS/task-134-report.md`.

**Pendências:** selecionar/validar engine ou adapter público que encontre resultados das fontes aprovadas; ainda não há URL de vaga elegível para validar cap positivo, parser, projeção e Excel. A129-01, A129-03.4 e T16 permanecem abertas.

## Atualização T135 — 2026-12-11

A consulta gerada passou a incluir palavras da plataforma após `site:`/`inurl:` sem afrouxar validação ou política de fetch. Corrigida também a inicialização PostgreSQL para executar a migração aditiva `allowed_paths` dentro da instalação offline; a tabela antiga no volume persistente não era atualizada pelo `CREATE TABLE IF NOT EXISTS`, causando `UndefinedColumn` no preview/worker. Build Docker, inicialização do schema, `/health/ready`, preview autenticado e dashboard foram confirmados. Run único LinkedIn Jobs examinou 10 URLs, rejeitou todas por escopo, salvou zero e não fez fetch. T135 não comprova relevância positiva. A129-01.3, A129-03.4 e T16 seguem pendentes; ver `task-135-report.md` no checkout.

## Atualização T137 — 2026-12-11

Alinhado o host `br.linkedin.com/jobs/view` do planejamento como busca indexada distinta de `www.linkedin.com`; consulta e captura validam host/caminho exatos. Preview Docker mostrou `source_review_pending`; run de uma página examinou 10 candidatos, 10 fora de escopo, zero hits/fetch. Nenhuma policy mudou. Há drift a auditar separadamente: SQL read-only mostrou `allowed_paths=NULL` para reviews existentes de `linkedin.com`/`www.linkedin.com`, embora o TODO histórico descreva caminhos limitados. Ver `task-137-report.md` no checkout.

## Atualização T139 — 2026-12-11

`collector/vacancy_runner.py` agora consulta a meta `target_valid` com o mesmo critério de `run_counts`: vagas distintas, novas desde o início do run, não importadas, válidas e sem evidência revogada. Fetches pendentes reservam slots enquanto estão em voo, mas não contam como válidos; ao atingir a meta, o run registra `target_valid_reached` e interrompe buscas restantes. `py_compile` e `git diff --check` passaram; nenhuma operação Docker, teste automatizado ou coleta executada devido à validação concorrente. QA positiva/negativa em Docker continua aberta. Auditoria posterior do principal confirmou que os paths de `linkedin.com` e `www.linkedin.com` foram reconciliados pela rota normal; `br.linkedin.com` segue sem review. A prévia após restart ainda aguarda QA.


## Atualiza??o T157 ? contrato expl?cito no XLSX (2026-12-11)

No checkout do caminho registrado, `collector/vacancy_excel.py` agora acrescenta ao final da aba `Vagas` as 28 propriedades na ordem de `vacancy-output-v1`, mantendo as 17 colunas legadas. `data_publicacao` (inclusive a coluna legada `Data`) usa a proje??o compartilhada do JSON e o XLSX mant?m convers?o para `America/Sao_Paulo`. Total de 63 colunas, sob o limite 64 do importador. `py_compile`, self-check AST de alinhamento/data/limite de c?lula e `git diff --check` passaram; nada de Docker/runtime foi feito nesta tarefa. Relat?rio no checkout: `.superpowers/sdd/PLANEJAMENTO-VAGAS/task-157-report.md`.


## Atualiza??o T159 ? fetch de origem mesclada (2026-12-11)

O checkout agora terminaliza antes do fetch hits de origem com `duplicate_of`, e `publish_reviewed_hit` revalida o pointer e o `Resource.id` sob locks policy ? vaga ? hit ? lease. Captura stale n?o publica nem modifica a proje??o: hit ainda na origem termina duplicate/merged_vacancy; hit j? movido para alvo ? reencaminhado a pending sob o job_id atual. `py_compile`, self-check est?tico e `git diff --check` passaram; sem Docker/coleta/testes automatizados. QA de concorr?ncia real segue pendente. Relat?rio: `.superpowers/sdd/PLANEJAMENTO-VAGAS/task-159-report.md`.


## Atualiza??o T156 ? or?amento agregado do cache de m?dia (2026-12-11)

`collector/vacancy_media.py` agora limita cache a 16 MiB/4096 itens por owner. O helper serializa escritores do mesmo owner por advisory transaction lock, calcula uso direto da tabela indexada por owner e faz a soma+upsert na mesma transa??o; recusa transa??es fora de READ COMMITTED para n?o usar snapshot antigo. Se cache legado j? exceder o cap, a opera??o falha antes de insert/expurgo. Purges existentes alteram a pr?pria tabela e refletem automaticamente na pr?xima soma, sem contador paralelo ou migra??o. Self-check AST, `py_compile` e `git diff --check` passaram. Sem runtime, concorr?ncia Docker ou downloader; relat?rio `.superpowers/sdd/PLANEJAMENTO-VAGAS/task-156-report.md`.


### Revis?o T156 ? ordem do lock por owner (2026-12-11)

Ap?s revis?o independente, movi o advisory lock do owner para depois dos locks de policy e antes de qualquer lock de vaga em `persist_post_image`. Isso evita ciclo de espera se uma transa??o do mesmo owner persistir mais de um job. READ COMMITTED, soma e upsert permanecem na mesma transa??o. `py_compile`, assert est?tico da ordem e `git diff --check` passaram; concorr?ncia runtime segue pendente. Relat?rio T156 atualizado.


## Atualizacao T162 ? presets e contato (2026-12-11)

No checkout registrado, o preset `backend` passou a incluir cargos de arquitetura de software, DevOps, plataforma e cloud, mais tecnologias secundarias do mapa; a UI chama isso explicitamente de Backend / arquitetura e plataforma e esclarece que sinais de infraestrutura nao validam a vaga. `CONTACT_TERMS` inclui `email`. Mantidas as cinco familias do mapa. `py_compile`, self-check AST e `git diff --check` passaram; o self-check dinamico nao pode importar o planner porque o Python host nao tem `pydantic`. Sem Docker, preview, coleta ou suite. O XLSX Buscas nao estava no caminho de Downloads; a decisao usa o plano/TODO. T162.1 e T162.4 runtime, defaults/localidade e preview 5x8 continuam pendentes. Relatorio: `.superpowers/sdd/PLANEJAMENTO-VAGAS/task-162-report.md`.


## Revisao da interface T162 ? datas e policy (2026-12-11)

O dashboard agora inicia uma janela movel de cinco meses e explicita que datas ficam em metadados no fluxo atual; hints associados por aria-describedby explicam senioridade, termos/literais, grupo OR de modalidade/localidade e variantes de contato. Preview bloqueia status de policy recusado/desconhecido; status aprovado e revisao pendente (indice publico apenas) continuam startable. `py_compile`, self-check estatico, `node --check`, `git diff --check` e Impeccable detect passaram. Sem render/Docker/preview/coleta. Defaults restantes e semantica geografica ainda pendentes. Relatorio checkout: `.superpowers/sdd/PLANEJAMENTO-VAGAS/task-162-report.md`.

## Estado consolidado — 2026-12-11 (retomada)

T162.6 runtime: migration no volume PostgreSQL elevou o CHECK de query para 2048; preview autenticado em 127.0.0.1:8093 produziu 80 consultas (0 omitidas, max 991 chars), 40 approved e 40 source_review_pending. Nenhum run foi criado. Startup iniciou 5 workers; concorrencia real e cache permanecem sem prova. README/setup agora usam o comando `docker` ativo, e labels WSL /mnt/<drive> sao normalizados. No momento final, o wrapper Docker retornou falha de sessao WSL para root e os endpoints nao responderam; estado do stack incerto. TODO cruzado atualizado: T166 arquitetura extensiva; T167 imagens/docs; T168 inventario/linkagem; T169 casos QA e bug Playwright `current_query_ids` pendentes.


## Auditoria do TODO — 2026-12-11

O TODO-vagas.md foi cruzado em 77 seções e 634 subtarefas: 460 concluídas e 174 abertas; 25 seções fechadas e 52 parciais. A auditoria identificou os critérios HTTP 503 no aceite T09 e compatibilidade funcional dashboard/contratos v2 em T169.9. Sem nova execução Docker/coleta: o último estado do runtime permanece incerto, e a entrega ainda não tem uma vaga pública validada de ponta a ponta com JSON/XLSX preenchidos. Detalhes e limites estão no resumo do TODO do checkout.

## Atualização verificada — 2026-12-11

O fluxo local documentado usa um comando: `docker compose up --build`. README já tinha esse início rápido; `docs/OPERATIONS.md` e `.env.example` foram alinhados para dizer que `.env` é opcional e os defaults do `compose.yaml` permitem inicialização local. `docker compose config --quiet` passou com a configuração atual e com `.env.example`; diff check passou. O boot/runtime foi validado anteriormente nesta sessão, sem repetição nesta revisão. Dashboard/API já estão no Compose; a aceitação de coleta positiva e exportação preenchida segue aberta no TODO. O card anterior contém registros históricos que podem estar desatualizados; conferir a seção Estado consolidado do TODO antes de inferir runtime.

## Estado verificado - retomada focada no TODO (2026-12-11)

- Contagem atual no checkout: 618 [x], 136 [ ], 754 caixas; 85 seções com 38 completas/43 parciais e quatro seções organizacionais vazias. Dezoito caixas duplicadas foram convertidas em notas; gates T16.1 e T23:1177 seguem abertos.
- T137: uma consulta real no host `br.linkedin.com/jobs/view` permaneceu `source_review_pending`, produziu zero hits/fetches e não alterou policy. T163: Bing observado com zero candidatos em escopo; Qwant interrompido por 429 antes do run; Yahoo não tentado.
- T162.3: preview read-only 5×8, 40 pares, zero omitidas, 20 approved/20 pending, localidades/modalidades nos ramos corretos e zero runs criados.
- T172: três subgates validados em API/PostgreSQL descartáveis, sem rede externa/volume persistente. Seguem pendentes uma vaga positiva ponta a ponta, engine Qwant/Yahoo, conta/fonte autorizada/login real, dados de export preenchidos, concorrência/fencing e recuperação do schema completo.
- Runtime deixou cinco serviços do projeto ativos; testes temporários removidos. Sem suite automatizada, commit ou push. Consulte o resumo consolidado do `TODO-vagas.md` antes de usar snapshots históricos neste card.

## Retomada focada no TODO — 2026-12-13 (sessão atual)

- Contagem recalculada diretamente do `TODO-vagas.md`: 761 itens, 637 concluídos e 124 abertos; 85 seções, 43 completas, 38 parciais e quatro organizacionais vazias. O resumo do TODO foi alinhado a essa contagem.
- Nesta retomada: documentação XLSX v1/JSON v2 corrigida para imagens; harness QA salva e imprime somente resumo sanitizado; totais por fonte/família adicionados à API e dashboard; contagem `target_valid` alinhada a revogação/expiração; sugestões de duplicata filtradas por owner; importação do checkpoint preserva timestamp/publicação, candidatura aplicada e evidência individual de contatos; contratos HTTP 409/503 e `Retry-After` reconciliados. Os novos subitens estáticos receberam QA independente quando aplicável.
- Uma coleta limitada Grupo Boticário/Gupy (`/job`, uma consulta) terminou `completed/query_budget_exhausted`, zero resultados, hits, fetches e vagas. O roteiro Playwright não chegou ao fim e não gravou `summary.json`; a falha posterior ocorreu depois do run, mas o `expect_response` exato não foi comprovado. Não repetir essa coleta sem motivo novo.
- Docker foi visto saudável durante uma janela anterior desta retomada; em rechecagem posterior, o wrapper `docker` no WSL e `wsl.exe -d Ubuntu-26.04 --exec id` ficaram sem resposta e GETs locais de API/dashboard falharam. Nenhum lifecycle foi executado nessa última checagem; runtime final permanece instável/não verificado.
- Gates principais: ainda falta anúncio público elegível para validar fetch→parser→persistência→JSON/XLSX com dados reais, fonte com timestamp de índice e imagem de postagem; faltam os cenários runtime de owner/replay/concor­rência, revisão/candidatura, datas, isolamento/rotação de credenciais e comparação com o XLSX original, ausente em Downloads. Sem login, contorno, réplica/carga ou commit/push nesta retomada.
- Patch de isolamento encontrou e corrigiu vazamento cross-owner em candidatos de duplicidade; o patch estático foi revisado. Evidência sem runtime não substitui o aceite operacional.

**Keywords:** TODO vagas, A129, T09, T139, T167, T169.8, T172, XLSX, ownership, Docker WSL, QA.

## Retomada focada — 2026-12-13 (continuação)

- TODO recalculado após novos subgates: 765 caixas, 641 concluídas e 124 abertas. QA independente PASS em T09/Postman, resumo XLSX T125/T126 e proteção de credenciais A→B→A em T172.2.1.1.
- T122: descrição exportável limitada a 5.000 caracteres em JSON-LD/fallback, registros importados/legados, `evidencias[].valor` de descrição e coluna Excel `Detalhes`; schemas v1/v2 declaram o limite. Parser/AST/schema/py_compile/diff-check passaram e QA independente PASS. Integração dinâmica do serializer não foi possível porque o Python host não tem `pydantic` e o CLI Docker via WSL ficou pendurado.
- DT-01.3.3.1 foi aberta para explicitar ação/invariantes de todas as 56 tabelas antes de qualquer alteração em `recovery.py` ou bancos. A matriz narrativa já cobre nomes e riscos; QA pediu decisões tabulares explícitas. Sem alteração de banco/código de recuperação.
- Estado runtime nesta janela: leitura `docker version`/`docker compose ps` bloqueou sem saída; somente o processo local do comando foi interrompido. Nenhum lifecycle Docker ou scraping foi iniciado. O último runtime saudável é histórico, não evidência do estado atual.

## Retomada T175 — 2026-12-13

- Preset `pt.linkedin.com/posts` foi adicionado como host/path exato em planner, runner, extractor, dashboard e planejamento. Consultas de indice publico podem deixar candidato pendente; fetch continua condicionado a approval atual, direitos e `allowed_paths`.
- Slug de post com UTF-8 percent-encoded agora e aceito pelo canonicalizador estrito, com rejeicao de percent escapes malformed, bytes ASCII codificados, separadores, traversal e double-encoding. Sintaxe e diff-check passaram; QA independente estatico PASS.
- Estado operacional desta janela: `docker compose ps` e `docker info` pelo wrapper PowerShell/WSL sem resposta por 10 s; endpoints 8025/8094 recusaram conexao. Nenhuma consulta/coleta ou lifecycle foi iniciada.
- TODO em 814 caixas: 689 concluidas e 125 abertas. T175.3 e o aceite operacional pendente; vaga positiva ponta a ponta segue sem prova.

## Diagnostico runtime — 2026-12-13

Duas execucoes autorizadas de `docker compose up --build -d` terminaram exit 0 e produziram builds das imagens. Em snapshots transitorios, `/health/ready` e dashboard retornaram HTTP 200, e PostgreSQL/SearXNG ficaram healthy; pouco depois, a API deixou de aceitar conexoes e o proxy do dashboard alternou entre 503 e `ERR_CONNECTION_REFUSED`. O CLI Compose voltou a travar durante leitura de logs/status. O container orfao `megabrain-vagas-worker-2` foi preservado. Nenhuma coleta foi iniciada; causa e estabilidade final nao estao determinadas.

A aba isolada do dashboard carregou `Buscar vagas` e o formulario foi limitado a 1 query/1 pagina/5 resultados. O POST de pre-visualizacao terminou `ERR_CONNECTION_REFUSED`; nao iniciou busca nem criou run. GET `/health` do dashboard e liveness, logo HTTP 200 nao prova disponibilidade da API. QA confirmou o contrato esperado. Motivo da queda upstream permanece sem evidencia.

### T175 live search follow-up — 2026-12-13

Two real UI runs were executed against the public index in the attached Compose session, each capped to one query, one page and five results. They completed normally, returned 10 raw items each, then rejected all items for exact host/path scope (9 host, 1 path). There were no eligible hits, source fetches, vacancies or exports. The source remains pending review, so no original page was fetched. API readiness and dashboard liveness returned 200 afterward. This is meaningful runtime evidence for the search and rejection gates; it is not the positive scrape/export milestone. T175.3 remains open.

## Atualização verificada — T175 www.linkedin.com/posts (2026-12-13)

- Suporte de discovery para `www.linkedin.com/posts` adicionado em preset/hint, domínio inicial do dashboard e planejamento; QA independente PASS em escopo exato, sem ampliar policy de fetch.
- TODO: 815 caixas (690 concluídas, 125 abertas). T175.3 continua aberta: 10 runs/17 consultas reais não encontraram hits persistíveis; 0 fetches, vagas ou export preenchido. O lote de oito consultas concluiu 8/8, com 50 resultados brutos e 48 candidatos estruturados rejeitados por escopo; erros Yahoo/Wikipedia no intervalo não podem ser atribuídos a consultas específicas.
- GET confirmou `www.linkedin.com` aprovado apenas nos caminhos registrados `/jobs/view` e `/posts`, direitos confirmados. Run `d5c2…`: 8 rejeições host + 2 path. Pós-setup, os cinco serviços Docker do projeto foram observados saudáveis.
- Nenhum login, bypass, carga, réplica extra, commit ou push.

## Checkpoint de autenticação e preflight — 2026-12-13

- TODO atual no checkout: 826 caixas, 696 concluídas e 130 abertas. Contagem recalculada após as últimas atualizações.
- T172.1.3.1: correção estática QA PASS. `latest_domain_access` escolhe a observação mais recente do owner atual antes de avaliar; credenciais só são elegíveis para `login_required` + HTTP 401 do anúncio + `fetch_error_code=login_required`. HTTP 200/parser, robots ou outra identidade não habilitam UI nem writer. Senhas não foram inseridas. Gupy testada no browser estava pública e com inscrições encerradas.
- O usuário definiu que o fluxo futuro deve verificar API/PostgreSQL, revisar domínios/caminhos, testar autenticação por ação **Try connect** sem scraping e liberar fetch limitado somente após conexão confirmada. `Try connect` e adapters de login continuam não implementados em T172.5.
- T172.5.2: preflight no dashboard revisado estaticamente e GETs host/API/proxy 200 em uma janela anterior; nenhuma busca foi iniciada. T172.5.2 e aceite visual de T172.1/T172.2 permanecem abertos.
- Pós-rebuild do gate: API/dashboard depois recusaram conexão (`ERR_CONNECTION_REFUSED`); `docker compose ps` ficou sem resposta por ~50 s e foi interrompido. Runtime visual não comprovado; causa do Docker/WSL permanece sem diagnóstico.
- DT-02 locator: JSON v1 preservado; v2/XLSX inclui locator canônico somente com evidência persistida alinhada; QA estático PASS, API/XLSX runtime aberto. A129-03.3 foi reconciliada com lista/detalhe/JSON v2/XLSX do run 76dc, IDs/URLs iguais, sem fechar os critérios multi-page/replay/data/estimativa.

**Pendências imediatas:** restaurar estabilidade do Docker/API e confirmar visualmente que HTTP 200 ambíguo oculta credenciais; depois continuar as tarefas operacionais bloqueadas. Não houve login, credencial, scraping ou commit/push nesta retomada.


### Atualizacao do fluxo de login e estado ? 2026-12-13

- Sequencia definida para implementar antes da raspagem: validar readiness da API/PostgreSQL; revisar dominios e caminhos novos; verificar acesso dentro do escopo aprovado; pedir credenciais no dashboard somente para URL/caminho com evidencia atual de `login_required`; testar com **Try connect** sem busca/raspagem; liberar fetch limitado somente apos `connected`. Nenhuma senha pelo chat.
- TODO conferido: 827 tarefas, 697 concluidas, 130 abertas. T172.5.2 e T172.5.3 permanecem abertas; a regra foi detalhada, nao implementada.
- Runtime: apos rebuild anterior, API/dashboard recusaram conexao; consultas Docker ficaram sem resposta e nao ha causa determinada. Nao repetir lifecycle nem iniciar coleta enquanto Docker/API estiverem indisponiveis.


### Reconciliacao do TODO ? 2026-12-13

- Removida uma caixa duplicada de T172.5.3; o requisito permanece aberto uma unica vez na secao T172.5. Saldo corrigido: 826 tarefas, 697 concluidas e 129 abertas.

### Atualizacao verificada — 2026-12-13

- TODO no checkout: 827 caixas, 698 concluidas e 129 abertas. T171.7.5.1 adicionou self-check AST focal para limitar timeout explicito de 45 s ao clique inicial de Dominios; QA independente PASS. T171.7.5 runtime permanece aberto.
- Preflight read-only informado: Compose healthy, API `/health/ready`=200, dashboard `/`=200; inventario de 10 dominios, 9 aprovados e `forum.xnxx.com` rejeitado por fora do escopo (`rights=false`), sem fetch. Gupy publico, outros `unknown`, zero `login_required`. Nenhuma coleta nesta inspecao. Try connect e gates de credencial seguem abertos.
- Run limitado posterior reportado pelo root: `95149395-8b92-44a5-84a6-6c41ca615592`, uma consulta Lever, 1 pagina, `results_per_query=5`, concurrency 1, completed em ~3,5 s; gateway devolveu 10 brutos, todos rejeitados por host; 0 elegiveis/fetches/vagas/export. Coverage indicou Qwant/Wikidata/Yahoo down. Nao classifica login nem prova ausencia/cobertura; nenhuma nova request foi feita para registrar o relato.



### A129-01.3/T163 - tentativa DuckDuckGo (2026-12-13)

- API readiness respondeu 200 e a pre-visualizacao pela interface passou para `jobs.lever.co`. Run `951dd163-ad80-47dc-9bc8-9127da3f0677`, uma consulta, uma pagina, limite 5 e concorrencia 1, terminou em aproximadamente 1,3 s com zero resultados brutos e `diag=duckduckgo state=unresponsive`; log SearXNG do run registrou `SearxEngineCaptchaException` (`CAPTCHA (br-pt)`) em 19:28:05Z; nao houve fetch, vaga ou exportacao. Sem bypass nem nova tentativa DDG nesta rodada.
- O rebuild restrito da API/dashboard terminou com codigo 0. Depois, API e dashboard estavam healthy nas portas 8025/8094; PostgreSQL e SearXNG permaneceram healthy. `forum.xnxx.com` foi rejeitado por estar fora do escopo, sem fetch. Nenhum estado `login_required` foi observado.
- Um engine indisponivel e resultado bruto zero nao demonstram ausencia de vagas, disponibilidade geral, relevancia ou cobertura. A129-01.3/T163 e o aceite positivo de vaga permanecem abertos.


### A129-01.3/T163 - resposta Bing limitada (2026-12-13)

- Run `76daa067-43a0-4b1b-bbe6-14beef41758f` consultou a fonte p?blica `github.com/issues` com uma consulta/p?gina, limite 5 e concorr?ncia 1. A nota marcou `diag=bing state=observed`, sem engine down.
- Foram 7 resultados brutos; 5 candidatos estruturados foram rejeitados por host e 2 ficaram sem atribui??o. N?o houve hit, fetch, vaga ou export; nenhum estado `login_required` foi observado.
- O run comprova somente uma resposta Bing e a aplica??o dos gates de escopo; n?o demonstra relev?ncia/cobertura nem aus?ncia de vagas. A129-01.3/T163 continua aberta.

## Retomada verificada — 2026-12-13 (T172.5/T12.571)

- Preflight read-only atual: API `/health/ready`, dashboard `/` e `/api/health/ready` HTTP 200; inventario owner-scoped 10 dominios (9 aprovados, 1 rejeitado), acesso 9 unknown/1 public, zero login_required/credential_eligible e nenhuma credencial salva. Nenhuma busca, fetch ou login nesta rodada.
- `collector/vacancy_runner.py` foi corrigido: `?` literal em SQL de query string causava placeholders extras pelo adaptador PostgreSQL; o delimitador agora usa `chr(63)`. O claim bloqueia repeticao anonima somente para o mesmo owner/host/path quando a observacao decisiva atual e HTTP 401 `login_required`; observacoes ambiguas preservam o bloqueio e `public` HTTP 200 posterior o limpa. QA estatico independente PASS, `py_compile`/`git diff --check` PASS. Nenhuma coleta runtime desta mudanca.
- Commit local `69f7ea0` contem exclusivamente `.gitignore`, que ignora `/exports/` e `/artifacts/`; branch esta um commit a frente de `origin/main`, sem push. Exports/capturas locais permanecem fora do indice. T12.571 continua aberto para auditoria seletiva do restante.
- Try connect e adapter permanecem nao implementados ate surgir URL elegivel com 401 confiavel, fonte/metodo autorizados e conta autorizada. A proxima verificacao operacional deve rebuildar somente API, preservar dados, e validar claim/fetch em uma coleta publica limitada; busca sem resultados nao fecha o gate de vaga positiva.
Docker follow-up (2026-12-13): build da imagem API terminou, mas `docker compose up --build -d --no-deps source-collector` falhou ao publicar `127.0.0.1:8025` já ocupada depois de recriar o container. API e proxy readiness continuaram HTTP 200, sem identificação segura de qual container serve a porta; o filtro read-only `docker ps` não listou container e o listener Windows pertence ao backend Docker. Nenhum outro container foi removido/parado intencionalmente. A imagem nova não foi confirmada em execução, sem busca ou scraping após a falha. Próximo passo é identificar o container/processo dono da porta antes de qualquer coleta.
Retomada de privacidade/filtros (2026-12-13): `/vagas/` agora aplica `Cache-Control: no-store`; o filtro de duplicidade e UI preservam somente `duplicada` após redaction, mantendo `duplicate_of=null` sem evidência e ID. JSON v2 libera o alvo somente se pertence ao mesmo owner; v1 mantém contrato. QA estático PASS, py_compile/diff-check PASS. Docker/runtime permanece aberto pois source-collector está `created` pelo conflito de porta 8025; nenhuma coleta após a tentativa de rebuild.
### Correção de inventário — 2026-12-13 21:28:53 UTC

Em TODO-vagas.md corrigi o inventário estático DT-01.3.3: a whitelist atual contém 28 nomes (26 tabelas do migrate_sqlite.TABLES + collection_jobs e collection_hosts), contra 57 CREATE TABLE no schema, portanto 29 tabelas ficam fora. Recovery não foi alterado: matriz por tabela/linhagem ainda não aprovada. Verificação: AST Python e contagem SQL; diff-check focal passou; sem validação runtime.

### Diagnóstico Docker/WSL — 2026-12-13 21:54 UTC

`megabrain-collector-vagas` `.env` local (ignorado) agora publica API 8026 e dashboard 8090 após a colisão observada em 8025/8094; ambos estavam livres na checagem. `docker compose up --build -d` terminou 0, builds e schema-init concluíram. Na amostra seguinte, PostgreSQL estava healthy, SearXNG starting, API running/health starting e dashboard running/healthy. O GET interno do dashboard `/health` deu 200; API interna e os GETs no Windows recusaram conexão. Logs registram fast shutdowns administrativos repetidos do PostgreSQL e claims falhos da fila, sem identificar ator. Nenhum run/search/login/fetch novo foi iniciado. T169.8.28 permanece aberta; não coletar até API, DB, dashboard/proxy acessíveis simultaneamente.

- Rechecagem 21:55 UTC: Windows GETs API readiness 8026, dashboard `/health` e proxy readiness 8090 recusaram conexão; não havia listeners Windows 8026/8090 apesar do Compose mostrar mapeamentos. Publish/forwarding continua falhando nesta observação, sem causa/ator identificado.


### 2026-12-13 ? Retomada de inicializa??o e retries

API: adicionado retry limitado para falha transit?ria do PostgreSQL na valida??o de startup (sem iniciar novas tentativas ap?s 90 s; falhas permanentes/auth/schema n?o s?o repetidas), healthcheck com start-period de 120 s. Loops de crawl e workers de vagas recebem backoff exponencial com jitter clampado a 1?30 s, resetado ap?s sucesso. Verifica??o: `py_compile`, revis?o QA independente e `docker compose build source-collector` PASS. T169.8.32 est? conclu?da no escopo est?tico; T169.8.31.1/.32.1 permanecem abertas para runtime isolado. A amostra Docker ap?s build reportou Postgres healthy, SearXNG/API starting e dashboard healthy; GET local ? API 8026 e ao dashboard 8090 recusou conex?o. Nenhuma coleta, fetch ou aba de navegador ocorreu nesta etapa.


### 2026-12-13 ? Auditoria e triagem

T08.432 estava mais amplo que o parser: titulos de suporte/hardware com `engineer` ou tecnologia de infraestrutura podiam passar. `collector/vacancy_parser.py` agora exclui cargos primarios de suporte/hardware em PT/EN, inclusive lideranca e formas masc/fem; palavras apenas sufixais em Software/Infrastructure Engineer nao mudam a elegibilidade. `py_compile` e QA independente PASS; sem teste ou vaga real. Auditoria independente das caixas concluidas continua em lotes ate T175.2; TODO atual 841 (707 [x], 134 [ ]). Corrigidas descricoes exageradas em DT-09, A129-03.1 e prosa/documentacao T173; nenhum gate runtime foi fechado por isso. GETs host em 8026/8090 seguem recusados na amostra atual; T169.8.28/.28.1 aberta. Nenhuma coleta, login ou navegacao ocorreu.


### 2026-12-13 23:03 UTC ? Rechecagem Docker CLI

`docker compose ps` ficou sem saida por 30 s; interrompi somente o cliente local, sem sinal aos containers. Snapshot Name/PID/PPID/ParentName nao encontrou `docker.exe` nem processo `wsl.exe` filho do shell; os processos WSL visiveis sao filhos do Docker Backend/servicos. Nao encerrei processo nem inferi causa. T169.8.28.1 agora compara context/endpoint + labels, API liveness/readiness interno e host, dashboard/proxy, bindings e owner, com resultado inconclusivo e sem guardar command line crua.


## Atualiza??o T171.7.6 ? 2026-12-13

O parser agora prioriza papel expl?cito no t?tulo, reconhece foco principal IA declarado na descri??o e usa `OUTRAS` para empate multi?rea; `stack_tags` e contratos de sa?da permanecem separados. `py_compile`, `git diff --check` e QA est?tico independente passaram. Self-check foi adicionado, mas n?o executado; n?o houve Docker ou coleta. TODO no checkout: 851 caixas, 717 conclu?das e 134 abertas. O gate operacional T171.7 continua aguardando an?ncio eleg?vel e valida??o de JSON/XLSX.


## Rechecagem Docker/WSL ? 2026-12-13 22:10 BRT

Compose identificado por label no contexto `default`, com bindings corretos 8026/8090. Dashboard `/health` e `/` responderam 200; API liveness/readiness falhou e proxy readiness deu 503/recusa. Os `StartedAt` de API/PostgreSQL avan?aram de ~21:57 para ~22:08 BRT sem lifecycle emitido pelo root; `docker events` filtrado n?o trouxe ator/evento. Logs da API registram PostgreSQL `AdminShutdown`, Uvicorn iniciou e encerrou, e healthcheck interno recebeu connection refused. Sem run/coleta/lifecycle/volume. Causa externa ou origem do shutdown continua sem identifica??o; T169.8.28 permanece aberta.


## Atualiza??o de retomada ? 2026-12-13 22:41 BRT

TODO no checkout: 852 caixas (718 conclu?das, 134 abertas). QA independente confirmou que a matriz proposta de DT-01.3.3 cobre as 57 tabelas de `collector/postgres.sql`; regras foram refinadas para falhar fechado em crosswalk/chave/manifesto amb?guos, preservar aliases de extra??o somente com parent authority e hash exatos, manter `purged_at` monot?nico e n?o scrubbear snapshot/rejei??o enquanto houver alias vivo compat?vel. A matriz continua explicitamente n?o aprovada; `collector/recovery.py` n?o foi alterado e a valida??o em duas c?pias descart?veis permanece pendente. A nota antiga de DT-04.2 foi separada como hist?rica pr?-DT-04.2.1; bloqueio est?tico de linhagem removido, aceite runtime macro aberto. GET em API readiness 8026 n?o recebeu resposta HTTP; nenhum dashboard GET, coleta, login, lifecycle ou mudan?a de volume ocorreu nesta janela.


## Atualizacao de codigo estatico - 2026-12-13 23:00 BRT

- A129-05: cancelamento agora prevalece sobre pausa ao recuperar lease expirada quando ambas as flags estao ativas; QA independente PASS.
- A129-08: candidatura aplicada sem `applied_at` legado e exportada como desconhecida/data nula; status e datas de JSON/XLSX/resumo compartilham a projecao, e schema condicional foi atualizado; QA independente PASS.
- A129-11: estados vazios foram adicionados a dominios, lotes e consultas; paginacao e totais preservados; QA independente PASS.
- A129-03: sem gap estatico nos pontos revisados; exige resposta publica autorizada para paginas/replay/data de indice/estimativa. Readiness da API em 8026 nao respondeu HTTP. Verificacao atual: `py_compile`, parse do schema JSON e `git diff --check` passaram; sem Docker, coleta, login, DB ou export runtime. TODO: 852 caixas, 718 concluidas, 134 abertas; macros de aceite permanecem abertos.


## Atualizacao de triagem de codigo ? 2026-12-13 23:03 BRT

A129-05, A129-06, A129-08 e A129-11 receberam correcoes estaticas e QA independente PASS: cancelamento vence pausa em lease expirada; `contractor` explicito fora do recorte nao vira apenas pendencia; status/data de candidatura e resumo de JSON/XLSX compartilham projecao; listas do dashboard mostram estado vazio. A129-03 e A129-09 nao apresentaram gaps estaticos nos pontos revisados, mas exigem anuncio/post publico elegivel para validar. Auditoria do Compose nao identificou causa estatica para API 8026 indisponivel; mapping/healthcheck sao coerentes e prontidao depende do PostgreSQL. T169.8 permanece inconclusiva ate correlacao runtime de container/listener/log. TODO segue 718 concluidas e 134 abertas; nenhuma coleta/export/login ou lifecycle foi executado.


## Atualizacao de aceleracao ? 2026-12-13 23:10 BRT

A129-05, A129-06, A129-08, A129-11 e T153 receberam correcoes/clarificacoes estaticas revisadas; T163.1 agora separa `zero_results` (somente resposta completa raw=0), `not_attributable`, `no_eligible_urls` quando URLs estruturadas foram rejeitadas, estados explicitamente bloqueados/rate-limited/CAPTCHA/unresponsive e `unknown` sem evidencia. A129-02/A129-03/A129-09 e T172.5/primeiro boot nao mostraram gap estatico adicional nas amostras revistas. Compose bind/healthcheck permanecem coerentes; a API 8026 nao respondeu ao GET, sem causa atribuida. TODO atual: 853 caixas, 719 concluidas e 134 abertas. Nenhuma coleta/login/lifecycle/DB/export runtime ocorreu; aceites de vagas positivas, concorrencia e exports permanecem abertos.


## Bloqueios restantes ? 2026-12-13 23:20 BRT

Mapa mutuamente exclusivo das 134 caixas abertas: 18 readiness/Docker, 45 fonte/anuncio publico, 2 originais DOCX/XLSX, 7 login/credencial e 62 fluxo/concorrencia/release (classificacao por bloqueador principal). A129-04/T139 e `run_counts` alinham estaticamente as regras de vaga valida nao duplicada; runtime ainda requer vaga real. Cofre de credenciais passou revisao estatica, mas Try connect depende de `login_required` confiavel e adapter especifico. Regras de retry permanentes/transitorias seguem sem causa estatica demonstrada para API 8026; catch-all de workers nao foi alterado sem taxonomia. Nenhum gate runtime fechou nesta auditoria.


## Recorrencia Docker e readiness ? 2026-12-13 23:41 BRT

No contexto root `default`, IDs da API/PostgreSQL foram vistos com StartedAt agrupado em 02:24:47/48Z; API `health=starting`, PG `healthy`, SearXNG `starting`, dashboard `healthy`, RestartCount=0/OOM=false. Captura posterior mostrou os mesmos IDs com ~15 s de uptime. Healthcheck interno API falhou com ConnectionRefused; API logs trouxeram `psycopg.OperationalError`/`database system is shutting down`; logs PG registraram fast shutdown/start/ready. GET API readiness e proxy sem HTTP, dashboard health 200 e sem listener Windows em 8026/8090. Docker events filtrados sem eventos; varredura estatica nao achou sinal de shutdown. `setup-docker.ps1` pode reconciliar PG em Compose up com config/imagem alterada, mas ordena stop apenas de API/dashboard. Nenhum lifecycle foi emitido; causa/autor permanece desconhecido. TODO T169.8 segue [ ], total 719 concluidas/134 abertas.


## Retomada verificada - 2026-12-14

- Current Docker Desktop context `desktop-linux` runs this checkout's Compose project on ports 8026/8090. API, PostgreSQL, SearXNG and dashboard were healthy; API readiness and dashboard/proxy host GETs returned HTTP 200. `collector-schema-init` exited 0.
- Run `00eb3360-0b04-4462-a73b-4603695badf1`: 40 approved queries completed, 301 raw results, 0 hits/fetches/vacancies. Structured candidates were rejected by exact host/path policy; provider errors and no eligible URL keep A129-01.3/T163 open. This is not evidence of no vacancies.
- Dashboard Playwright export of this run's empty result was verified: JSON v2 `[]`, XLSX tabs Resumo/Vagas/Buscas/Contatos/Contexto empresa with only the Vagas header, zero data rows. Temporary downloads were removed; audit records have `row_count=0`. T169.8.33 closes only this empty-export case.
- TODO currently reports 854 checkboxes: 723 done and 131 open. Positive vacancy fetch/export, provider coverage, source login adapter, and source XLSX/DOCX comparison remain open. No `login_required` source was observed.
- No general skill candidate was created: this was a project-specific QA continuation already represented in the TODO and QA harness.


### Docker CLI routing - 2026-12-14

The PowerShell profile routes `docker` to context `desktop-linux` only inside this checkout and keeps the WSL wrapper in other directories. Verified in normal PowerShell: context show, `docker compose config --quiet`, project containers, API readiness, dashboard health and root returned successfully. API/dashboard/PostgreSQL/SearXNG were healthy at the observation; historical 8021 ownership remains unknown and T169.8.28 stays open.

### Brave diagnostic - 2026-12-14

Enabled the standard Brave SearXNG engine for bounded diagnostics and added it to the dashboard/API selector. `docker compose up --build -d` succeeded. The approved-scope dashboard run `1d92cd45-6ca2-4e4f-851a-8781ca0ef21f` completed one query/one page with `rate_limited`, raw=0, zero hits/fetches/vacancies; no retry. SearXNG was restarted after that run to load the configuration. Health/readiness/root GETs were 200 after restart. This does not prove coverage, relevance or vacancy absence; T163 remains open.

### Populated export from legacy imports - 2026-12-14

Through the dashboard UI, `validation_status=valid` listed 87 legacy imported rows. JSON v2 and XLSX both returned 87 unique vacancy IDs; XLSX had Resumo/Vagas/Buscas/Contatos/Contexto empresa and 65 Vagas columns. All 87 JSON `data_coleta` and `data_candidatura` values were null, preserving the distinction between import time and collection/application dates. This verifies populated legacy export only; it is not evidence of a scraped public vacancy, full field parity, dates, contacts, pagination, or images.


### Schema date validation and export parity - 2026-12-14

Focused validation of the 87 valid legacy imports found `data_publicacao` could fail JSON Schema `oneOf`: one date-only value matched both date and date-time in the installed validator. Changed `oneOf` to `anyOf` in vacancy-output-v1 and v2. Re-exported via the isolated dashboard UI: list, JSON v2 and XLSX each had 87 IDs and exact set parity; all 87 JSON v2 items passed the schema, and one individual v1 output passed. There were 79 date-only publication values; all passed after the schema change. All 87 were imported, with `data_coleta` and `data_candidatura` null; a representative record retained `data_importacao` separately. Contact sheet had zero rows for this filtered data. This is only a legacy populated-export check; no new public vacancy was collected.

- T169.8/GitHub runtime 2026-12-14 02:23 BRT: no dashboard isolated tab, one Bing diagnostic query in approved `github.com/issues` scope, 1 page/5 results. Run `bc39e620-6746-433a-954a-531260229949` completed with 10 raw, 5 host rejects, 0 hits/fetches/vacancies; authenticated run/detail APIs returned 200. Root `github.com` preview is correctly outside the approved issues/discussions purpose. External web search found `MoonshotAI/kimi-code#2628`, but the collector did not retrieve it; gate remains open and zero results do not prove coverage. Docker/API/dashboard readiness healthy (200). No code change or automated suite.
- Aceleração/execução em lote 2026-12-14: atualizei a estratégia do TODO para usar a mesma vaga pública elegível em todos os gates compatíveis (fetch, parser, triagem, datas, API e JSON/XLSX), e uma segunda bateria curta para concorrência/owner, evitando repetir fluxos. Run UI Bing `bc39e620-6746-433a-954a-531260229949`: 10 brutos, 5 rejeitados por host, sem hit/fetch/vaga; gate GitHub positivo continua aberto. Contagem correta considera checkbox aninhada: 858 total, 727 concluídas, 131 abertas; o 94 observado por regex anterior excluía linhas indentadas.
- T169.8/GitHub follow-up 2026-12-14 02:32 BRT: second distinct bounded Bing query `MJ000797 "MoonshotAI" "Coding Agent"` in approved `github.com/issues`, 1 page/5 results. Run `206f00b2-9402-4c64-a40e-dbb45cdafb9b` returned `zero_results raw=0`, no hits/fetches/vacancies; authenticated run API confirmed terminal state. Do not repeat inside cache window. External issue remains uncaptured; no code changed, browser page closed; TODO remains 727 done/131 open.
- T169.8/Lever follow-up 2026-12-14 02:35 BRT: public search located a recent BriteCore Senior Python Backend Engineer page (remote, Argentina/Brazil). Dashboard preview confirmed `jobs.lever.co` approved; one Bing query/page/5-result diagnostic `ff8fc4e4-73ce-48fc-83c1-a1421fb37df0` returned 10 raw, 5 host rejects, no hit/fetch/vacancy. Collector did not retrieve the externally located page; no scope widening or repeated query. Browser page closed; Lever acceptance remains open.
- A129-01.3/T163 follow-up 2026-12-14 02:47 BRT: added built-in Mwmbl to the bounded diagnostic selector and SearXNG config; its installed adapter uses the public API without credentials or challenge solving and notes a small index. Compose rebuilt/recreated API/dashboard/SearXNG; schema-init exited, PostgreSQL/SearXNG/API/dashboard healthy, API readiness/dashboard health=200. Dashboard diagnostic reused the same normalized BriteCore query previously sent to Bing, now via Mwmbl; run `38aecd81-6522-4ae8-aa39-df31f0cf1574` returned `zero_results raw=0`, no hits/fetches/vacancies. Distinct engine key/query run shows cache isolation; provider relevance and public candidate capture remain open. No automated suite; QA tab closed.

Runtime 2026-12-14: uma consulta UI limitada para `jobs.lever.co`/backend (1 página, cap 5) terminou sem resultado (`raw=0`, sem hit/fetch/vaga), run `5652a882-50dc-4567-9249-e79bffbdb84b`; provider listou engines indisponíveis (Brave/Qwant/Wikidata/Wikipedia/Yahoo). Compose/API/dashboard/PostgreSQL/SearXNG estavam healthy. Não prova ausência/cobertura. TODO: 131 tarefas abertas.

Lever API candidate (2026-12-14): registered `https://api.lever.co/v0/postings/britecore` via dashboard seeds. Inventory showed `pending`, `access=unknown`, exact `/v0/postings/britecore`; `add_seed_candidates()` only records review metadata. No external API request, policy approval, search or fetch. Official Lever docs describe the public postings endpoint; scope review remains necessary before integration/use.

## Atualização verificada — 2026-12-14 04:51 BRT

Run UI `5496d99f-057a-47a1-b1dc-acf4e202919e` consultou API pública Lever CI&T (família IA, 30 dias): 55 hits já conhecidos, 11 fetches completos e 44 deduplicados; nenhum job único novo. A amostra mostrou falso positivo por texto institucional “AI” em vagas .NET/Tax. `collector/discovery.py` agora exige limites de palavra, dá prioridade ao título e ignora termos genéricos de IA isolados na descrição. Assert focal no container após rebuild passou, API readiness HTTP 200; histórico persistido não foi limpo nem reconsultado após a correção. TODO atual: 731 concluídas/130 abertas. Aceite do filtro corrigido em novo lote e cobertura dos demais provedores seguem pendentes.
### Verificação de coleta e exportação BriteCore (2026-12-14)

Run `015eee9a-2a33-4b58-b65c-55ef8c42324c`: endpoint público Lever aprovado da BriteCore retornou 10 registros brutos; 1 anúncio Backend/Python foi coletado com fetch completo e criado como ID `v-833ff0b72d7b570bfa079d85f9ba58258946d96b`. Continua `pending`, sem contar como vaga válida, pois localidade, abertura, contato e contrato carecem de evidência. JSON v2 e XLSX tiveram o mesmo ID. XLSX foi reaberto em memória com cinco abas; a linha continha `Data coleta`, status de candidatura desconhecido, `Data candidatura` nula e URL original. A129-01.3.8 está concluída; fonte múltipla/cobertura continuam abertas.

### Revalidação pública isolada — T169.6 (2026-12-14)

Banco de QA collector_test_vacancy_revalidation_20261214_01, removido após confirmar zero conexões; nenhum registro/policy ativa foi alterada. A rota real de revalidação executou 1 fetch público HTTP 200 da vaga BriteCore Senior Python Backend Engineer, run 1138619e-9599-4b3f-ad3a-8823c27a2d88, status completed, uma tentativa. contractor foi corretamente marcado out_of_scope, candidatura permaneceu unknown sem data aplicada; JSON v2/XLSX filtrados pelo fixture alinharam ID, status/motivo e cinco abas. data_coleta antiga permaneceu distinta de last_checked_at novo. T169.6 concluída; aceites de elegibilidade completa e smoke Playwright/Postman T169.8 ainda abertos.


## megabrain-collector-vagas ? execu??o em lote e acelera??o 05:48 BRT (2026-12-14)

- Rebuild restrito de `source-collector`; API readiness/dashboard e cinco servi?os Compose healthy. Uma busca pela UI, limitada a 1 consulta no escopo aprovado `api.lever.co/v0/postings/britecore`, run `c17c1d1e-14cf-4d3c-9542-04c891c792ca`: 10 brutos, 5 hits por ?rea, 4 fetches completos e 1 duplicata. Quatro an?ncios tinham data de publica??o vis?vel em 2024/2025 e foram exclu?dos por janela; o restante era uma vaga j? conhecida de 2026-12-11. 0 novas v?lidas.
- Export JSON v2 e XLSX filtrados pelo mesmo run: ambos 5 registros e mesmo conjunto de IDs; workbook com 5 abas. Arquivos QA ficaram em `exports/`, caminho ignorado pelo Git. TODO continua 735 conclu?das/128 abertas; T169.8 continua sem aceite positivo integrado.
- Experimento inicial de remover filtro Lever por `createdAt` aumentou fetches de an?ncios antigos; o run mostrou `datePosted` expl?cita fora da janela e a altera??o foi revertida antes da reconstru??o final. O parser agora trata `contractor` como contrato desconhecido/pending, sem afirmar equival?ncia PJ; revis?o est?tica/py_compile e rebuild passaram, mas nenhum an?ncio dentro da janela exercitou esse caso.
- Nenhuma skill gen?rica foi criada: evid?ncia espec?fica de um board Lever, sem procedimento cross-repo suficiente. Navegador isolado fechado ap?s a coleta.


## megabrain-collector-vagas ? coleta p?blica Oowlish e export real 05:57 BRT (2026-12-14)

A p?gina oficial de carreiras Oowlish liga para o board Lever p?blico; o feed de 10 postings tinha cargos recentes de Backend/Data. Run UI `443f37cd-9254-4f55-89cf-e05519b46660`, limitado a duas consultas Backend e Dados/BI, uma p?gina, 100 resultados por query, 5 fetch workers e janela 2026-07-14?2026-12-14: 20 brutos, 8 hits, 7 fetches completos, 1 duplicata, 7 vagas novas ?nicas e 0 v?lidas; todas 7 pendentes por crit?rios ainda sem prova. O primeiro ciclo de tentativas falhou por `NameError: date is not defined`; corrigi o import em `collector/discovery.py`, rebuild restrito e o lote enfileirado foi retomado at? completar. API retornou 7 linhas; JSON v2 e XLSX tiveram os mesmos sete IDs, XLSX OOXML com 5 abas/7 linhas. As datas de coleta est?o presentes; candidatura desconhecida e data nula em todos. Exports QA locais permanecem sob `exports/` ignorado. TODO permanece 735 conclu?das/128 abertas; T169.8 integrado e validade positiva continuam abertos.

A p?gina oficial validada foi `https://www.oowlish.com/careers`; o board apontado ? `jobs.lever.co/oowlish`. Fonte oficial consultada: p?gina Careers Oowlish. Nenhuma skill gen?rica foi criada: esse resultado depende da integra??o espec?fica do ATS Lever. Navegador isolado fechado ao terminar.

## megabrain-collector-vagas - parser Data Engineering e coleta curta (2026-12-14 06:14 BRT)

Parser: `collector/vacancy_parser.py` agora reconhece `Data Engineering` em titulo, perfil e familia; titulos de engenharia de dados priorizam `ENGENHEIRO_DADOS` mesmo quando a vaga lista Python. Elegibilidade remota aceita pais/localidade explicitos em JSON-LD `jobLocation` (incluindo Recife, Pernambuco, Brazil), e controle com United States isolado continua inelegivel. Rebuild restrito de `source-collector` e smoke dentro do container passaram.

Coleta UI real pos-build `40348d6d-bb2f-49ae-a9a8-708b17e0bef4`: 1 consulta, 1 resultado bruto, 0 hits/fetches/vagas. Nao validou o parser por anuncio novo e nao exercitou export. Resumo do TODO reconciliado: T16.1 ja tinha prova positiva no run `14197ba5-0658-4a06-b5e4-50399235d90e`; T169.8 integrado continua aberto. Contagem sem alterar caixas: 735 feitas/128 abertas. Sem suite automatizada e sem commit/push.
## megabrain-collector-vagas - retomada T171.7/T169.4 (2026-12-14 06:27 BRT)

T171.7.7: auditoria read-only no Docker alinhou area/stack/duplicate_of para uma vaga em list_page/get_detail/JSON v2, e Categoria/Stack/Duplicada de da exportacao XLSX existente; JSON/XLSX tinham os mesmos 7 IDs. Owner tem 0 duplicate_of em 263 vagas; macro T171.7 segue aberto ate surgir uma duplicata real. A rota dashboard recebeu rate_limit durante leitura, entao nao foi alegado aceite HTTP atual.

T169.4: run unico controlado `9bd84c13-efff-435e-955a-00edcdf32eef`, 1 consulta QA/RPA, 10 brutos, 1 hit, 1 vaga pending, 0 validas e fetch blocked; concluiu antes de pause/resume/cancel. Nao houve segundo run. O TODO agora tem 864 caixas (736 concluidas/128 abertas); 1 subitem foi concluido, nenhum gate de run foi fechado. Parser Data Engineering tambem foi rebuildado e smoke no container passou, mas a coleta pos-build anterior nao teve hit para exercitar export.
## megabrain-collector-vagas - conflito geografico fail-closed (2026-12-14 06:55 BRT)

Revisao QA independente encontrou risco: texto “remote in Brazil” poderia sobrepor JobPosting.jobLocation somente nos EUA. O parser agora registra `job_location_conflict`, deixa `brazil_eligible=null`/pending e o validador manual bloqueia enquanto houver conflito; localizacoes mistas com Brasil continuam elegiveis, salvo applicantLocationRequirements estrangeiro. Ajustei tambem a reconciliacao de revalidacao para limpar `True` antigo quando a nova resposta declara exclusao/conflito, preservando valores anteriores somente quando o dado novo esta ausente sem conflito.

Rebuild restrito `docker compose up --build -d source-collector` terminou; schema-init saiu e API ficou healthy. Smoke isolado dentro do container: Brasil estruturado=True; EUA sem evidencia Brazil=None/pending; EUA + texto remoto Brasil=None e bloqueado; lista Brasil+EUA=True. Revisao QA confirma callers/triage/persistencia. Sem suite, nova coleta ou escrita em dados de vagas; o run real pos-patch previo retornou zero hits. T169.8 integrado segue aberto.

### Atualiza??o verificada ? 2026-12-14 07:38 BRT

T169.4 foi fechado ap?s valida??o headless real dos controles pela dashboard no run `b8312c9d-c14f-4374-9c76-ed3348f0e5f3`: pause/resume/cancel aceitos; cancelamento ocorreu no checkpoint entre consultas ap?s uma p?gina completa. Evid?ncia: `artifacts/qa-vacancies/t169-4-controls-20261214/summary.json`. O run n?o encontrou vaga, ent?o n?o prova cobertura.

A policy `www.linkedin.com` agora permite apenas `/jobs/view` e `/groups`, com leitura p?blica e sem login/bypass; `linkedin.com` segue em `/posts`. O run `c7c94a4c-5e27-4230-89dd-42798ae422e3` em grupos teve zero resultados e n?o prova cobertura. Credenciais permanecem indispon?veis para Try connect, pois n?o h? sinal `login_required`. Owner atual: 265 vagas, 0 `duplicate_of`. TODO observado: 865 caixas, 740 conclu?das/125 abertas.

## Atualiza??o 2026-12-14 07:54 BRT
## Atualizacao 2026-12-14 07:54 BRT
Run 075dece4-70bc-48ea-9714-4b3d099a36c7 pela UI em portal.gupy.io: 1 consulta/pagina, 20 brutos, 18 rejeitados por host e 2 hits tecnicos (homepage conhecida/duplicate e pagina generica /vagas/out_of_scope), nenhum anuncio individual ou valido. JSON v2 e Excel filtrados foram acionados; ledger confirmou 2 linhas e hash de 64 caracteres por export. Conteudo/destino local nao verificados; sem login_required ou imagem. Ver TODO T169.8.34.

## Atualizacao 2026-12-14 08:07 BRT
Run limitado fb7bab23-9534-4f71-a029-32183cbf016d em `jobs.lever.co` aprovado: 3 consultas/1 pagina, 7 resultados brutos, todos rejeitados por host, zero hits/fetches/vagas; nao houve rate limit/retry. A129-01.3/T163 continua aberto; evidencia nao demonstra ausencia nem cobertura.

## Atualizacao 2026-12-14 08:24 BRT
Lever API run 41964d06-62ea-4650-af70-0a2dce6853b4: 10 postings brutos, um candidato em hit para job conhecido (`fetch_status=duplicate`, sem novo HTTP); pendente, sem validade nova. GET list/detail/JSON v2/XLSX responderam, mesmo ID, workbook cinco abas/uma linha, coleta presente e candidatura unknown sem data. A129-01.3/T163 subtask de discovery/host-path fechada com escopo limitado; aceite macro continua aberto. TODO 865/741/124. Dashboard aberto em aba separada Chrome 2, endpoints 200 e console sem erros.

## Retomada operacional e observabilidade Lever (2026-12-14 15:06 BRT)
`source-collector` foi rebuildado isoladamente; API readiness e dashboard health responderam HTTP 200 e os cinco serviços do projeto permaneceram saudáveis. Run público UI `37560aaa-9a98-48a8-839c-5157116d6600`, BriteCore/Lever `qa_rpa`, uma consulta/página: 10 registros brutos, nenhum candidato retido, hit/fetch/vaga nova zero; isso não demonstra ausência nem cobertura. A nota `raw_unattributed` confundia omissão pelo adapter com resultado sem atribuição; `adapter_omitted_count` agora separa os casos. A nova nota ainda precisa de validação runtime numa consulta distinta permitida pelo cache. TODO: 881 tarefas (752 concluídas, 129 abertas).

## Atualizacao verificada 2026-12-14 15:57 BRT
A129-08.2 foi revista por QA independente e revalidada em container apos corrigir o caso de evidencia anterior somente em ield_evidence; estado/checks estao em TODO-vagas.md. Run publico T162.3 100287f8-f779-43ac-8df3-5c29149539ad em 	.me/s concluiu sem hits (4 brutos rejeitados por host). Cinco servicos estavam healthy; zero runs/leases ativos; nao houve export vazio. Proxima tarefa de coleta precisa usar preview/cache exato para consultas novas. Grafo local existente preservado.

## Evidencia T162.3 parcial verificada (2026-12-14)
Um run de cinco consultas aprovadas concluiu, mas duas vagas ficaram pendentes por fetch bloqueado/duplicado e nenhuma foi validada. Lista, detalhe, JSON v1/v2 e XLSX alinharam IDs, schemas, cinco abas e data_coleta/status de candidatura. A tentativa Telegram teve zero hits. QA do dashboard/captura permanece no TODO; exports locais podem conter dados pessoais e estao ignorados pelo Git. Nenhuma aprovacao de cobertura/ausencia foi inferida.


## Retomada e pausa para reinicio (2026-12-14 17:59 BRT)
A129-01.3.12 foi validada apos rebuild limitado: preview UI recusou a raiz `api.lever.co/v0/postings` (`rejected_query_scope`) e aprovou `api.lever.co/v0/postings/britecore` (1/1), sem run. Limite: a policy permite qualquer slug sob `/v0/postings`, nao e especifica de BriteCore. Run controlado `11dbe115-3af3-4974-b432-c1d23505a47d` encontrou somente vaga conhecida (`duplicate`), sem fetch novo ou vaga valida; JSON v1/v2 e XLSX alinharam o ID, workbook cinco abas, datas/status conferidos; SQL pos-run indicou zero runs/leases e browser/contexto fechados. QA independente confirmou. TODO `megabrain-collector-vagas/TODO-vagas.md`: 893 itens, 764 concluidos e 129 abertos; gates de coleta publica positiva e preview cache/leases continuam abertos. Nenhuma nova coleta prevista antes da pausa.


## Retomada e exports verificados (2026-12-14 21:20 BRT)

- Branch `megabrain-collector-vagas`; commits `9e0790fed28f10d41d989ddfbee227f817ed9c4c` e `9003695` foram enviados para `origin/megabrain-collector-vagas`; TODO e subitem T169.8.37 estao publicados.
- Preview de cache/lease por consulta e UI foram implementados; nove self-checks offline passaram em paralelo dentro do container existente. Docker Compose manteve cinco servicos saudaveis; API/dashboard health 200.
- Run Oowlish `80eb4ff3-7f91-49ef-820c-1e9a4dff6c93`: uma consulta aprovada, um hit ja conhecido (`duplicate`), nenhuma vaga nova; detalhe e JSON v1/v2 individual passaram schema. Downloads JSON v2 e XLSX pelo dashboard tiveram um ID comum, cinco abas, data de coleta e paridade de candidatura. Status permaneceu `desconhecida`, data null; nenhum PATCH de candidatura.
- `T169.8.37` registra somente esse recorte. Selecao/revalidacao nao exercitada; T162.3 e macro T169.8 continuam abertos. Evidencia sanitizada em `artifacts/qa-vacancies/live-lever-oowlish-backend-20261214/completion.json`; arquivos de saida estao em `exports/`, ignorados pelo Git.


## Atualizacao verificada - 2026-12-14 22:13 BRT

Commit `1a57611` foi enviado para `origin/megabrain-collector-vagas`. Rebuild seletivo da API terminou com sucesso; API readiness e dashboard health responderam 200, e os cinco servicos Compose do projeto estavam ativos. Os 10 self-checks offline passaram em quatro workers. Export real do run Oowlish `80eb4ff3-7f91-49ef-820c-1e9a4dff6c93`: JSON v2 e XLSX com um ID igual, `data_coleta` presente, candidatura `desconhecida` e data nula; workbook com cinco abas. O hit era duplicata existente, sem vaga nova. A129-02.2.2 provou idempotencia, uma unica extracao concorrente e isolamento de owner com fixtures em DB QA descartavel; isso nao fecha coleta publica nova. TODO atual: 901 caixas (777 concluidas, 124 abertas). T16/T169.8, imagem positiva e login/Try connect seguem pendentes. GPU nao usada: nao ha etapa GPU neste fluxo.

## MegaBrain Collector Vagas - lote multi-fonte e export (2026-12-14 23:00 BRT)

- Um unico run `7625c266-c7db-4c39-8139-bef65e213a08` concluiu 40/40 consultas aprovadas em oito escopos, cinco familias, `contact_variants=false`, limite de dez hits por consulta e concorrencia de fetch 5. Resultado: 23 hits, 22 duplicatas e uma leitura publica completa; dez linhas projetadas (nove pendentes, uma fora do escopo), uma nova unica e zero novas validas.
- JSON v2 e XLSX filtrados tiveram os mesmos dez IDs, sem repeticoes; XLSX abriu com cinco abas. Artefatos locais em `megabrain-collector-vagas/artifacts/qa-vacancies/massive-moderate-7625c266-c7db-4c39-8139-bef65e213a08/`. Sem autenticacao, follow, bypass ou candidatura. T162.3 e T169.8 macro seguem abertos por falta de vaga nova valida e prova de cobertura; API nao lista leases globais.
- Docker: cinco servicos ativos; API, dashboard, PostgreSQL e SearXNG healthy. README atualizado de nove para onze self-checks; a validacao 11/11 pertence ao rebuild anterior. GPU nao usada: coleta, parse e export nao tem etapa GPU. TODO: 915 (790 concluidas, 125 abertas). Commit/push ainda pendentes no momento do registro.

## Commit e push confirmados - 2026-12-14 23:12 BRT

O checkout `megabrain-collector-vagas` foi commitado no `7d395af` e enviado a `origin/megabrain-collector-vagas`; `git ls-remote` confirmou o mesmo hash e o working tree ficou limpo. API `/health/ready` respondeu `ready`, dashboard `/health` respondeu `ok`, e os cinco servicos Compose permaneceram ativos (quatro healthy; selective-browser sem healthcheck).

## Ajuste de classifica??o a partir do an?ncio real (2026-12-14 23:21 BRT)

O XLSX/JSON do run `7625c266-c7db-4c39-8139-bef65e213a08` mostrou `Senior Java Engineer (AWS & Microservices)` sem ?rea/perfil apesar das tags Java/Spring. A regra ROLE_TITLE n?o reconhecia esse t?tulo e, mesmo ap?s reconhecer o perfil, sinais AWS no t?tulo produziam OUTRAS. O c?digo agora reconhece Java Engineer/Engenheiro Java e prioriza a regra Backend. Rebuild seletivo e readiness 200; diagn?stico focal no container com t?tulo/tags reais retornou BACKEND_LINGUAGENS/DEV_JAVA. N?o rodei su?te nem fiz nova coleta. Persist?ncia da classifica??o continua pendente pela janela de 24 h da revalida??o normal. TODO 918/791/127; T171.7.9 permanece aberto.

Atualizacao final 2026-12-14 23:23 BRT: parser Java Engineer foi commitado em `a9784e0` e enviado a `origin/megabrain-collector-vagas`; hash remoto confirmado e checkout limpo.

## T620 no-follow validado em fetch real (2026-12-14 23:27 BRT)

No run `7625c266-c7db-4c39-8139-bef65e213a08`, a postagem publica `v-cd0d8d9e3da6fe5c7465ad41936dd09a024d3457` teve dois links extraidos. PostgreSQL em transacao `READ ONLY`: ambos ficaram `pending`, nenhum tinha `automatic_collection=true`, e nenhum URL correspondente estava em `crawl_queue`. Junto a revisao estatica e ao check offline MockTransport, fechei T620 para esse comportamento; limite: a prova live e de uma postagem, nao de todo adapter/browser. Evidencia sanitizada em `megabrain-collector-vagas/artifacts/qa-vacancies/massive-moderate-7625c266-c7db-4c39-8139-bef65e213a08/no_link_follow_readonly.json`. TODO 919/793/126. Commit `b95955a` enviado e remoto confirmado; checkout limpo.

## Telegram/Instagram: descoberta limitada e disponibilidade de motores (2026-12-14 23:37 BRT)

Usei preview exato aprovado/cache miss/sem lease e um run de 1 consulta para cada: Telegram `t.me/s` (`dc4724bf-7a30-41e9-a794-9f30806ebffe`) e Instagram `instagram.com/p` (`c540cddb-7f04-4a37-aa71-1b7d8bbf416f`). Ambos concluiram com 10 resultados brutos do Bing, todos rejeitados por host, 0 hits/fetches/vagas; sem export. GET-only do detalhe das queries confirmou `rej=host:10` e engines down. Logs SearXNG registraram falhas/limites em provedores; nao alterei cabecalhos/proxy para contornar CAPTCHA, 429 ou bloqueio. Evidencias QA em `megabrain-collector-vagas/artifacts/qa-vacancies/t620-telegram-live-20261214/summary.json` e `instagram-backend-live-20261214/summary.json`; TODO T169.8.54/.55. TODO 921/795/126. Commit `e1b9555` foi enviado a branch e hash remoto confirmado; checkout limpo.
