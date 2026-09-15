---
pm-task: true
projectId: "3lr4d144mu1rhrgp"
parentId: "fase-2-design"
id: "t0116mu2v0216"
title: "2.4 — Fluxo de autenticação"
type: subtask
status: backlog
priority: medium
start: "2026-09-15"
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: []
subtaskIds: []
dependencies: []
createdAt: "2026-09-15T00:00:00.000Z"
updatedAt: "2026-09-15T00:00:00.000Z"
completed: ""
---

# 2.4 — Fluxo de autenticação

Subtask do projeto TCC — Engenharia Criptográfica

## 📚 Pesquisa (estado atual)

**Fluxo de autenticação**: login, registro, reset de senha, roles/permissions. Senhas com **bcrypt** (hash, nunca plaintext). Tokens **JWT** com expiração. O **Security by Design** (notas.txt) exige que a autenticação seja projetada desde o início, não adicionada depois.

## 🔧 Ferramentas relevantes do catálogo

Caddy (TLS), bcrypt (hashing), JWT (tokens), Semgrep (validação de auth)
