---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: collector-artifact-extractor-20260924
title: Bloco D — Artifact/Extractor (acesso ≠ formato)
type: task
status: done
priority: medium
start: 2026-09-24
due: ""
progress: 100
assignees: []
tags:
  - arquitetura
  - extractor
  - refactor
subtaskIds: []
dependencies:
  - "[[bloco-c-source-gateway|Bloco C — SourceGateway (HN/Wikipedia como implementações do contrato)]]"
createdAt: 2026-09-24T15:10:00-03:00
updatedAt: 2026-09-24T15:20:00-03:00
completed: 2026-09-24
---

Project: [[megabrain-collector|megabrain-collector]]

`PLANEJAMENTO.md` §31/§7/§8/§9: separar "acesso" (policy/robots/fetch/budget de
bytes) de "formato" (parse por kind/MIME) em `collector/web.py::extract()`, que
tinha as duas responsabilidades misturadas num único if/elif.

## Escopo
- [x] `ContentExtractor` (Protocol) — mesmo padrão do `SourceGateway` (Bloco C).
- [x] `HtmlExtractor`/`TextExtractor`/`PdfExtractor` migrados do if/elif de `web.py::extract()`.
- [x] Registro `EXTRACTORS` por `kind`; `web.py::extract()` delega, não parseia inline.
- [x] Ordem policy→fetch→parse preservada (regressão pega por teste existente, corrigida).

## Fora de escopo nesta rodada
Extractors de Imagem/DOCX/XLSX/PPTX/Audio/Video (§9.3/§9.4) e modelo completo
`CollectedArtifact` com lineage `parent_artifact_id` (§7) — nenhum Gateway
atual produz artefato filho (ZIP, HTML com PDF embutido) para justificar a
estrutura. Mesmo princípio do Bloco C: não inventar abstração sem consumidor
real.

## Entrega (24/09)
- `collector/extractor.py` (novo): `ContentExtractor` Protocol + `ExtractedContent`
  + `HtmlExtractor`/`TextExtractor`/`PdfExtractor` + registro `EXTRACTORS`.
- `collector/web.py::extract()`: reduzido a acesso (policy/fetch/budget) +
  despacho pro extractor do registro; `detect_kind()`/`parse_html()`/`pdf_text()`
  continuam em `web.py` (§8 e testes existentes os chamam direto).
- Testes: `tests/test_extractor.py` (3 casos novos). Suite completa: 351 passed,
  25 skipped, mesma falha pré-existente não relacionada (`test_repository.py`).
