---
pm-task: true
projectId: "[[TCC|TCC — Engenharia Criptográfica]]"
parentId: "[[fase-3-—-implementação|Fase 3 — Implementação]]"
id: t0132mu2v0232
title: 3C.2 — Limite de requisições
type: subtask
status: backlog
priority: medium
start: 2026-09-15
due: ""
progress: 0
assignees:
  - "[[pedro cezar]]"
tags: []
subtaskIds: []
dependencies: []
createdAt: 2026-09-15T00:00:00.000Z
updatedAt: 2026-09-15T00:00:00.000Z
completed: ""
---

# 3C.2 — Limite de requisições

Subtask do projeto TCC — Engenharia Criptográfica

## 📚 Pesquisa

A proteção contra abusos implementa rate limiting granular por endereço IP e por conta de usuário em rotas sensíveis como login e reset de senha, bloqueando requisições repetitivas de força bruta de forma automática.

## 🔧 Ferramentas relevantes

Caddy (módulos de rate limit e filtragem), OWASP ZAP (simulação de ataques de repetição), Semgrep (auditoria de regras de contenção)
