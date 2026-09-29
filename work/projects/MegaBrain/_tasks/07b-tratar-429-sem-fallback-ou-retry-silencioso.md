---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-reliability-quality-audit-20260929"
id: "mb-429-recovery-20260929"
title: "Tratar 429 e recovery sem fallback silencioso"
type: "subtask"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["arquitetura", "performance", "confiabilidade", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-provider-inventory-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Tratar 429 e recovery sem fallback silencioso

Project: [[MegaBrain|MegaBrain]]
Parent: [[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]

## Resultado esperado

Validar comportamento do provider real após 429; representar cooldown da conta/conexão física, preservar Retry-After e exigir escolha humana para outra rota.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] UI/API/worker mostram mesma identidade limitada e tempo restante; não disparam geração automática no cooldown.
- [ ] Preflight não limpa falha de geração nem é reportado como geração comprovada.
- [ ] Uma rota diferente só é chamada depois de escolha/consentimento explícitos e seu custo/quota são conhecidos ou aceitos.
