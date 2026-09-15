---
pm-task: true
projectId: "3lr4d144mu1rhrgp"
parentId: "fase-1-fundamentacao"
id: "t0109mu2v0209"
title: "1.4 — Shift-left"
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

# 1.4 — Shift-left

Subtask do projeto TCC — Engenharia Criptográfica

## 📚 Pesquisa

Shift-Left é o conceito operacional que traduz a filosofia Security by Design em prática concreta. A metáfora é simples: as verificações de segurança devem ser 'empurradas' para o início do processo, ao invés de ficarem restritas ao final. Na prática, isso significa que segurança não é um teste de penetração realizado na véspera do lançamento — é algo que começa na modelagem de dados, na definição da arquitetura, na escrita do primeiro endpoint. É muito mais barato prevenir uma vulnerabilidade no design do que corrigi-la depois que o sistema já está em produção. Aplicado ao projeto, Shift-Left transforma cada fase do desenvolvimento em uma oportunidade de identificar e eliminar riscos de segurança, desde o design até a implementação e os testes.

## 🔧 Ferramentas relevantes

Semgrep (SAST integrado ao código), Trivy (scan de dependências no início), OWASP ZAP (DAST para validação), Caddy (configuração de headers de segurança desde o setup)