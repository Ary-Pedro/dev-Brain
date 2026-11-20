---
pm-task: true
projectId: "[[TCC|TCC — Engenharia Criptográfica]]"
parentId: "[[fase-2-—-design-e-arquitetura|Fase 2 — Design e Arquitetura]]"
id: t0116mu2v0216
title: 2.4 — Fluxo de autenticação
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

# 2.4 — Fluxo de autenticação

Subtask do projeto TCC — Engenharia Criptográfica

## 📚 Pesquisa

O fluxo de autenticação e autorização define o ciclo de vida da identidade do usuário: registro seguro, validação de credenciais com fator de custo apropriado, emissão de tokens de sessão efêmeros e renováveis, além do mapeamento de permissões granulares baseado em papéis (RBAC).

## 🔧 Ferramentas relevantes

Caddy (transporte protegido por TLS), bcrypt (hashing resiliente), JWT (padronização de claims e tokens), Semgrep (análise de controle de acesso)
