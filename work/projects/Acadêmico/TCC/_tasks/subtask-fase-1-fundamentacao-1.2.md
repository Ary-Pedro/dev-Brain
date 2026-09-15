---
pm-task: true
projectId: "3lr4d144mu1rhrgp"
parentId: "fase-1-fundamentacao"
id: "t0107mu2v0207"
title: "1.2 — Segurança desde o design"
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

# 1.2 — Segurança desde o design

Subtask do projeto TCC — Engenharia Criptográfica

## 📚 Pesquisa

Security by Design é uma filosofia fundamental para o desenvolvimento de sistemas modernos. Em vez de tratar a segurança como algo que se 'adiciona' ao final do processo — como um teste de penetração realizado pouco antes do lançamento —, o sistema é projetado pensando em segurança desde o primeiro momento. Isso significa que a modelagem de dados já considera quais informações são sensíveis e precisam de proteção, que a arquitetura já define fronteiras de segurança entre camadas, e que cada decisão de design é avaliada sob a perspectiva de vulnerabilidade. A ideia central é que é muito mais barato e eficaz prevenir uma vulnerabilidade no design do que corrigi-la depois que o sistema já está pronto ou em produção. Aplicar essa filosofia à aplicação web significa que a segurança não é uma fase do projeto — é a base sobre a qual tudo mais é construído.

## 🔧 Ferramentas relevantes

Trivy (scan de vulnerabilidades em dependências), Semgrep (análise de segurança no código), OWASP ZAP (teste dinâmico de segurança), Gitleaks (detecção de segredos no código)