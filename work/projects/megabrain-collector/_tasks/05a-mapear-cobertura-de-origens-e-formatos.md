---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[05-discovery-cobertura-e-politica-de-origens|P2 — Ampliar cobertura com descoberta genérica e governada]]"
id: cl-source-coverage-map-20260929
title: Mapear cobertura de fontes, formatos e lacunas
type: subtask
status: done
priority: medium
start: 2026-10-01
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - discovery
  - sources
  - governance
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T23:33:00-03:00
---

# Mapear cobertura de fontes, formatos e lacunas

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[05-discovery-cobertura-e-politica-de-origens|P2 — Ampliar cobertura com descoberta genérica e governada]]

## Resultado esperado

Inventariar adapters/fontes permitidas, formatos parsers (HTML/PDF/RSS/JSON etc.), limites de extração/truncamento, autorização e taxa de falha.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Mapa separa disponível, configurado, permitido, configurável e não suportado.
- [x] Categorias e filtros não restringem artificialmente a API à narrativa/MegaBrain.
- [x] Lacunas prioritárias justificadas por consultas e falhas reais, não por lista hipotética.

## Mapa de cobertura — 2026-10-01
Fontes: código em `agent/backlog-loop` (`collector/registry.py:13`, `adapters.py:16`, `gateway.py`, `extractor.py:139-373`, `web.py:84-89`) e agregados somente-leitura no Postgres real (sem texto-fonte). Instante: 2026-10-01 ~02:30 -03.

### Fontes
| Fonte | Disponível (código) | Configurado/ativo | Permitido (política) | Configurável | Dados reais |
|---|---|---|---|---|---|
| hackernews | gateway sem auth | sim | pública, rate limit | enable/interval/retention | 3 docs |
| wikipedia | gateway sem auth | sim | pública | idem | 4 docs |
| rss | feeds por URL (`registry.py`) | feeds a cadastrar por operador | só feeds cadastrados, HTTPS/IP público | feeds + credenciais | 25 docs |
| web (crawl) | `crawl_queue` + `web.extract` | sim, **bloqueado por aprovação** | domínio `approved` + finalidade + direitos | revisão de domínio | 3.100 docs html, 3.103 hosts distintos |
| web (pesquisa pontual SearXNG) | `research_materials` | sim (engines: duckduckgo, google cse, brave, bing, qwant) | robots/HTTPS/IP público; veto `rejected`/`revoked` | modo `stored_only/combined/exploratory_only` | 18 docs `searxng_web` |
| Fonte nova (ex.: API paga, redes sociais) | — | — | — | exige novo `SourceGateway` (protocolo existe) | **não suportado** |

### Formatos
| Formato | Extractor | Dados reais |
|---|---|---|
| HTML / JS shell | `HtmlExtractor` (+ detecção de SPA shell) | 3.100 (100% do crawl) |
| TXT | `TextExtractor` | 0 |
| PDF | `PdfExtractor` (valida `%PDF-`) | **0 documentos reais** |
| DOCX/XLSX/PPTX | extractors OOXML | **0** |
| Imagem | `ImageExtractor` | **0** |
| RSS/feed | `feeds.py` | 25 |
| JSON/API | só gateways HN/Wikipedia | 7 |
Código cobre 7 formatos; o acervo real só contém HTML+feed+API. Formatos binários estão **implementados mas sem prova em dado real**.

### Taxa de falha e autorização (crawl_queue, 4.246 itens)
completed 3.095 (72,9%) · `policy_denied` 746 (17,6%) · `source_unavailable` 254 (6,0%) · `ConnectError` 102 · `RemoteProtocolError` 25 · `ConnectTimeout` 13 · `ReadTimeout` 10 · `TypeError` 1. Todos os não-concluídos estão `archived`. `exploration_domain_review` tem **0 linhas**: nenhum domínio aprovado hoje; os 3.095 concluídos são anteriores ao gate do Bloco A. Descoberta: 50.024 candidatos `pending`, 1 `rejected`.

### Qualidade observada (3.150 documentos)
`publication_date_unknown` 3.121 (99,1%) · `text_truncated` 393 (12,5%) · `language_unknown` 245 · `language_mismatch` 89. Idioma: pt 2.811, en 89, sem idioma 218.

### Categorias e filtros
Categoria é filtro/rótulo editorial (`research_materials`: histórias/enquete/novela_tropos), não whitelist de site; o crawl/descoberta não depende de categoria (política de domínio é por hostname). Nenhuma rota exige categoria do MegaBrain.

### Lacunas priorizadas (por dado real, não hipótese)
1. **Data de publicação ausente em 99%** — bloqueia frescor e `valid_from` temporal (06b/04b). Extrair `published_at` de JSON-LD/metadados no `HtmlExtractor`.
2. **Backlog de aprovação**: 0 domínios aprovados × 50.024 candidatos pendentes — descoberta sem escoamento; precisa fluxo de revisão em lote (05b/09c).
3. **`policy_denied` 17,6%** — verificar se robots/HTTP estão negando legitimamente ou por falso-positivo (05b).
4. **Truncamento 12,5%** — avaliar limite de bytes/chars por formato (06b).
5. **Formatos binários sem uso real** — rodar amostra autorizada de PDF/DOCX antes de declarar suporte (05c).
6. **Idioma desconhecido/mismatch (334 docs)** — detector de idioma.


## Revisão final — 2026-10-01 23:33 -03:00

- Revalidação somente-leitura no PostgreSQL real: 51 materiais; 31 query runs distribuídos entre `combined=9`, `exploratory_only=6`, `legacy=9`, `stored_only=7`; 68 relações query-item. Categorias/formato/provider agregados sem imprimir texto: documentação 2, enquete 8, fábula 3, histórias 19, notícias 12 (7 URLs distintas, 1 truncado), novela_tropos 7. `crawl_queue`: 3.095 completed/1.151 archived. `exploration_domain_review` continua sem aprovação explícita registrada.
- A matriz de capacidades e limitações segue válida; métricas antigas estão claramente marcadas como fotografia temporal. O estado atual acima foi adicionado, sem mascarar ausência de prova real de PDF/DOCX ou cobertura universal.
- Critérios atendidos; aprovada como mapa de cobertura, sem alegar que todos formatos foram comprovados. Parent discovery continua aberto para revisão/governança/cobertura adicional.
