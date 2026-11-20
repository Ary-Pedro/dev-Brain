---
pm-task: true
projectId: "[[TCC|TCC — Engenharia Criptográfica]]"
parentId: "[[fase-3-—-implementação|Fase 3 — Implementação]]"
id: t0134mu2v0234
title: 3C.4 — Certificado HTTPS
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

# 3C.4 — Certificado HTTPS

Subtask do projeto TCC — Engenharia Criptográfica

## 📚 Pesquisa

A configuração do servidor web impõe HTTPS em todas as rotas com certificados TLS gerados e renovados automaticamente, ativando HSTS para impedir conexões inseguras e aplicando headers de isolamento de contexto no navegador.

## 🔧 Ferramentas relevantes

Caddy (automação completa de certificados e HSTS), OWASP ZAP (auditoria de cifra e certificados), Semgrep (validação de headers de resposta)
