---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[04-producao-audiovisual-ate-mp4|P1 — Fechar produção audiovisual real até MP4 validado]]"
id: mb-media-capability-map-20260929
title: Mapear capacidades de mídia e responsabilidade do composer
type: subtask
status: done
priority: high
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - video
  - midia
  - mp4
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[01a-inventariar-provedores-por-modalidade|Inventariar provedores e capacidades por modalidade]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T23:46:00-03:00
---

# Mapear capacidades de mídia e responsabilidade do composer

Project: [[MegaBrain|MegaBrain]]
Parent: [[04-producao-audiovisual-ate-mp4|P1 — Fechar produção audiovisual real até MP4 validado]]

## Resultado esperado

Deixar explícito o que MegaBrain faz localmente e o que depende de upload ou provider externo. Avaliar imagem, narração/áudio, vídeo generativo e composição por perfil, com limites e custos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Composer local é descrito como montagem de mídia fornecida e não como geração de vídeo/imagem.
- [x] Cada modalidade exibe formatos, limites, dependências e rota efetiva; WAN Pollinations permanece não chamada até preço/quota e consentimento.
- [x] Decisão de integração é documentada por perfil e custo/benefício sem criar adapter especulativo.


## Execução iniciada — 2026-10-01 23:38 -03:00

- Iniciada auditoria de documentação e implementação real do composer/provedores; escopo restrito ao mapa de capacidades, sem chamar rota externa ou consumir crédito.


## Entrada em revisão — 2026-10-01 23:44 -03:00

- Conferidos README, inventário de providers e callsites reais do composer (`media/render.py`, `video_broker.py`, `videogen.py`, `voice/registry.py`). Texto deixa inequívoco que o composer usa visuais fornecidos/aprovados e não gera imagem/vídeo/lip-sync automaticamente.
- Catálogo real `/ai/routes` consultado por dentro do container: 7 rotas ativas cadastradas (3 texto, 3 imagem, 1 vídeo); áudio/TTS separado. Todas as rotas comerciais estão com preço/cota/crédito unknown e `unknown_cost_requires_fallback_approval=true`. WAN: última tentativa `preflight` verificada, nenhuma geração (`last_generation_attempt=null`). Nenhum provider foi chamado.
- Atualizado `docs/ai-provider-inventory-2026-09-29.md` com snapshot de runtime sem credenciais; README agora referencia contrato de roteiro e inventário; política de docs passou a aprovar explicitamente os documentos técnicos existentes.
- Evidência estática/doc: `python3 tools/check_docs.py` passou; `python3 -m unittest tools.tests.test_check_docs -v`: 4 passaram; `git diff --check` limpo.


## Review final — 2026-10-01 23:46 -03:00

- Revisão de docs e callsites confirma a separação de responsabilidades, capacidades e dependências; snapshot de runtime descreve as rotas atuais sem mascarar `unknown`, e ausência de geração WAN foi confirmada pelo catálogo real.
- `python3 tools/check_docs.py`, 4 testes de `test_check_docs` e `git diff --check` passaram.
- Sem geração externa, sem custo e sem alteração de dados. **Subtarefa aprovada e `done`.** Grupo audiovisual ainda não fechado: 04b e 04c seguem pendentes.
