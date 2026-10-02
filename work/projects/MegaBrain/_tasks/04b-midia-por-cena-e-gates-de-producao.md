---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-audiovisual-mp4-20260929"
id: "mb-scene-media-review-20260929"
title: "Fechar mídia por cena, revisão e invalidação de gates"
type: "subtask"
status: "in-progress"
priority: "high"
start: ""
due: ""
progress: 60
assignees: ["[[pedro cezar]]"]
tags: ["video", "midia", "mp4", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-media-capability-map-20260929", "mb-script-contract-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-01T23:50:00-03:00"
---

# Fechar mídia por cena, revisão e invalidação de gates

Project: [[MegaBrain|MegaBrain]]
Parent: [[04-producao-audiovisual-ate-mp4|P1 — Fechar produção audiovisual real até MP4 validado]]

## Resultado esperado

Implementar/provar o fluxo de asset por plano/cena, fala/narração/áudio quando aplicável, status de geração/upload, QC e aprovação; mudanças devem invalidar gates derivados.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Cada asset é ligado a cena e versão do roteiro; falta, erro ou aprovação ficam claros na UI.
- [ ] Geração/retentativa tem consentimento de custo, limite e idempotência; não cria tarefas em massa.
- [ ] Editar direção ou mídia invalida revisão/render anterior de modo previsível e recuperável.


## Execução iniciada — 2026-10-01 23:50 -03:00

- Iniciada auditoria dos gates por cena, autorização e invalidação na API/worker/UI. Será verificado código e regressões sem chamar provider externo; rota desconhecida permanece sem consumo.
