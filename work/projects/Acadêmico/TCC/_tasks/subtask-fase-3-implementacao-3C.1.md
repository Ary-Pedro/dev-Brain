---
pm-task: true
projectId: "3lr4d144mu1rhrgp"
parentId: "fase-3-implementacao"
id: "t0131mu2v0231"
title: "3C.1 — Proteção contra injeção"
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

# 3C.1 — Proteção contra injeção

Subtask do projeto TCC — Engenharia Criptográfica

## 📚 Pesquisa (estado atual)

**Validação de input**: XSS, SQLi, CSRF prevenidos. Todo input validado + output sanitizado. O **Shift-Left** (notas.txt) exige que a prevenção seja desde o design da API, não na correção. OWASP Top 10 é a referência.

## 🔧 Ferramentas relevantes do catálogo

Semgrep (SAST), OWASP ZAP (DAST), Ruff/Biome (code quality)
