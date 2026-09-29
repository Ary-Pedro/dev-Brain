---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-video-modes-20260929"
id: "mb-mode-specific-ui-20260929"
title: "Construir UI e gates específicos por formato"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["formatos", "produto", "ux", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-content-mode-contracts-20260929", "mb-news-mode-20260929", "mb-vlog-collection-modes-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Construir UI e gates específicos por formato

Project: [[MegaBrain|MegaBrain]]
Parent: [[05-modos-proprios-noticias-vlogs-coletaneas|P2 — Criar modos de vídeo próprios, sem herdar regras de ficção]]

## Resultado esperado

Depois da modelagem, expor ações por modalidade de conteúdo e impedir estados/campos ficcionais irrelevantes de poluir outros fluxos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Cada modo apresenta etapas e formulários pertinentes com loading/erro/vazio/sucesso.
- [ ] Alternar modo não perde conteúdo nem reaproveita aprovações incompatíveis.
- [ ] Fluxos verificados no painel real e por contrato API; não só em protótipo.
