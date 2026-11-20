---
pm-task: true
projectId: "[[TCC|TCC — Engenharia Criptográfica]]"
parentId: "[[fase-3-—-implementação|Fase 3 — Implementação]]"
id: t0122mu2v0222
title: 3A.3 — Sistema de login e tokens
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

# 3A.3 — Sistema de login e tokens

Subtask do projeto TCC — Engenharia Criptográfica

## 📚 Pesquisa

A implementação do subsistema de autenticação contempla rotas de registro, verificação de credenciais com hashing robusto, emissão de tokens JWT com expiração curta e mecanismos de rotação de refresh tokens, tratando exceções de forma segura sem expor dados internos.

## 🔧 Ferramentas relevantes

Caddy (proteção do endpoint de auth), bcrypt (derivação de chave de senha), JWT (manipulação de tokens seguros), Semgrep (inspeção de rotas de login)
