---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-reliability-quality-audit-20260929"
id: "mb-runtime-docs-release-20260929"
title: "Alinhar deploy, documentação e gates de release"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["arquitetura", "performance", "confiabilidade", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-live-integration-smoke-20260929", "mb-provider-setup-ux-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Alinhar deploy, documentação e gates de release

Project: [[MegaBrain|MegaBrain]]
Parent: [[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]

## Resultado esperado

Revisar README/PLANEJAMENTO/OpenAPI/fluxo Studio com foco em ações disponíveis, provedor e custo; integrar smoke test de Compose incluindo a rede Collector.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Guia de operação inicia/valida os serviços certos e detecta migration, rede e API cruzada.
- [ ] Cada afirmação de capability marca runtime comprovado, apenas configurado, planejado ou indisponível.
- [ ] Documentação remove entry OmniRoute e diferencia composição local de geração automática.
