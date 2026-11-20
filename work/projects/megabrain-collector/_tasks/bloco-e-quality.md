---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: collector-quality-framework-20260924
title: Bloco E — Quality (ExtractionQuality como parte do dado e do controle de fluxo)
type: task
status: done
priority: medium
start: 2026-09-24
due: ""
progress: 100
assignees: []
tags:
  - arquitetura
  - quality
  - refactor
subtaskIds: []
dependencies:
  - "[[bloco-d-artifact-extractor|Bloco D — Artifact/Extractor (acesso ≠ formato)]]"
createdAt: 2026-09-24T15:15:00-03:00
updatedAt: 2026-09-24T15:33:00-03:00
completed: 2026-09-24
---

Project: [[megabrain-collector|megabrain-collector]]

`PLANEJAMENTO.md` §31/§11/§9.1: tornar qualidade parte do dado e do controle
de fluxo, resolvendo estruturalmente texto curto, HTML SPA, truncamento e PDF
escaneado.

## Escopo
- [x] `ExtractionQuality` (`state` + `warnings[]`) — dimensões separadas, não um score único (§11).
- [x] Detecção de shell de SPA por 3 sinais combinados (nunca só `text_length`, §9.1).
- [x] `web.py::extract()` vira gate real: `rejected` nunca produz `Item`.
- [x] `partial` (texto curto/truncado) ainda produz `Item` — comportamento de truncamento preservado.

## Fora de escopo nesta rodada
- Expor `ExtractionQuality` no contrato de wire (`quality_warnings` de
  `v2.py`/`contracts/v2.1/*.schema.json`) — enum fechado, versões tratadas
  como congeladas (precedente 2.0→2.1); exigiria v2.2 completo sem consumidor
  real pedindo hoje.
- Dimensões capture/render/OCR (§11.1/§11.2/§11.4) — sem sinal real disponível
  hoje (sem tracking de bytes parciais, sem engine de OCR).

Mesmo princípio usado nos Blocos C/D: não inventar abstração/migração sem
consumidor real.

## Entrega (24/09)
- `collector/quality.py` (novo): `ExtractionQuality` + `assess()`.
- `collector/extractor.py`: `ExtractedContent.warnings`; `HtmlExtractor`
  detecta `html_incomplete` (SPA shell).
- `collector/web.py::extract()`: chama `assess()`, rejeita antes de construir `Item`.
- Testes: `tests/test_quality.py` (6 casos novos, incluindo 1 end-to-end via
  `web.extract()`). Suite completa: 357 passed, 25 skipped, mesma falha
  pré-existente não relacionada.
