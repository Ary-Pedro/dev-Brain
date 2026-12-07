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
last_verified: 2026-12-06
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
Branch local `megabrain-collector-vagas`, base 513030c5a1056a26dd3d912c76d22178c24e0acf. T01 adicionou fallbacks DEV locais aos Compose e um `.env` ignorado com segredos aleatórios (valores não registrados); `config --quiet` e build Docker passaram. `scripts/setup-docker.ps1` foi executado uma vez com exit code 0 e três verificações posteriores de `/health/ready` retornaram HTTP 200 `ready`; essa evidência é histórica. Na tentativa DT-01 mais recente, readiness falhou, e `psql` respondeu `the database system is starting up`; schema/contagens não puderam ser inspecionados e backup/restore/rollback continuam pendentes. Sem lifecycle ou remoção de volumes nessa tentativa. O código instala `postgres.sql` e migração `research-query-links-v2` offline e verifica metadata/migração no startup; runtime atual não foi confirmado. T02 tem schemas e projeção de vagas em `collector/vacancies.py`; recoleta registra before/after, preserva primeira captura, candidatura e triagem, e ignora capturas mais antigas que a projeção. A migração `vacancy-projection-v2` bloqueia referências não validadas a journal até existir bridge transacional de autorização. T04 adiciona gerador puro em `collector/vacancy_queries.py`: entrada validada, presets PT/EN, filtros de domínio `site:`, janelas/metadados inclusivos, variantes contato/ampla e corte determinístico por orçamento; a saída é `VacancyQuery`. Operadores de data no texto ficam desativados por padrão; não há rota, runner ou busca externa. `py_compile` e `git diff --check` passaram; API/prévia e operação permanecem pendentes. Browser preflight está pendente; dashboard segue ausente da imagem/Compose. XLSX de referência possui Resumo/Vagas/Buscas e 188 registros (43/44/101); estas contagens são do checkpoint, não vagas revalidadas.

## Como consultar
1. Plano vigente no checkout: `PLANEJAMENTO-VAGAS.md`, execução em `TODO-vagas.md`.
2. Pontos existentes: SearXNGSearchGateway e filtro por domínio em discovery.py; leitura pontual em research_materials.py; web.policy/fetch; storage/auth/dashboard.
3. Grafo próprio: `graph/megabrain-collector-vagas/graph.json` e `GRAPH_REPORT.md`. 82 arquivos Python, 1.251 nós/3.654 arestas; extração estrutural local sem LLM, docs não incluídos. Grafo antigo MegaBrain preservado.

## Próxima ação
Reproduzir uma janela estável da composição exclusiva para concluir DT-01: inventariar schema/contagens, testar backup/restore em volume temporário distinto e leitura psql/API. Identificar o controlador de stop/start somente com evidência. Dashboard depende de T10. Não declarar coleta funcional nem readiness estável a partir da resposta transitória. ETL/Drive/Flow são etapas posteriores do usuário.
<!-- @generated:end -->

<!-- @user:start -->
<!-- @user:end -->
