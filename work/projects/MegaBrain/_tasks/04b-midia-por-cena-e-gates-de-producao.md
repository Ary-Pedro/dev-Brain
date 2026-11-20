---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[04-producao-audiovisual-ate-mp4|P1 — Fechar produção audiovisual real até MP4 validado]]"
id: mb-scene-media-review-20260929
title: Fechar mídia por cena, revisão e invalidação de gates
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
  - "[[04a-especificar-capacidades-de-midia|Mapear capacidades de mídia e responsabilidade do composer]]"
  - "[[03a-contrato-de-roteiro-e-perfis|Definir contrato de roteiro e campos por perfil]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T23:51:00-03:00
---

# Fechar mídia por cena, revisão e invalidação de gates

Project: [[MegaBrain|MegaBrain]]
Parent: [[04-producao-audiovisual-ate-mp4|P1 — Fechar produção audiovisual real até MP4 validado]]

## Resultado esperado

Implementar/provar o fluxo de asset por plano/cena, fala/narração/áudio quando aplicável, status de geração/upload, QC e aprovação; mudanças devem invalidar gates derivados.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Cada asset é ligado a cena e versão do roteiro; falta, erro ou aprovação ficam claros na UI.
- [x] Geração/retentativa tem consentimento de custo, limite e idempotência; não cria tarefas em massa.
- [x] Editar direção ou mídia invalida revisão/render anterior de modo previsível e recuperável.


## Execução iniciada — 2026-10-01 23:50 -03:00

- Iniciada auditoria dos gates por cena, autorização e invalidação na API/worker/UI. Será verificado código e regressões sem chamar provider externo; rota desconhecida permanece sem consumo.


## Entrada em revisão — 2026-10-01 23:51 -03:00

- Code review dos gates em `media/render.py`, `media/video_broker.py`, schemas de mídia e UI de Episódio/Cena: assets ficam vinculados à cena/script, hash de fonte e revisão; review/QC por cena e direção com revisão/hashes; render revalida inputs durante execução e não persiste resultado obsoleto. Geração tem orçamento/seleção e idempotência de jobs; retentativas são explícitas e versionadas.
- Suíte direcionada em container efêmero com o código montado: `test_render_contracts.py`, `test_visual_qc.py`, `test_quality_gate_failures.py`: **29 passaram**. Não foi chamada API externa.
- Snapshot do banco de produção é impeditivo apenas para prova audiovisual final (scripts aprovados=0, shot assets=0; tracked na 04c); critérios de implementação desta subtarefa passam por audit/teste, não são critério de output final.


## Review final — 2026-10-01 23:51 -03:00

- Review confirmou que alterações de direção/cena invalidam snapshot e approvals derivados, e o render reconsulta os dados/hash antes de persistir; fluxo não transforma preview em entrega nem cria execução ilimitada. Os 29 testes direcionados passaram.
- **Subtarefa aprovada e `done`.** Distinção importante: isso fecha gates de implementação, não prova geração audiovisual real. A tarefa de MP4 04c permanece `blocked` sem roteiro aprovado e assets reais permitidos; parent audiovisual não deve ser finalizado ainda.
