---
pm-task: true
projectId: "3lr4d144mu1rhrgp"
parentId: "fase-1-fundamentacao"
id: "t0110mu2v0210"
title: "1.5 — Criptografia para web"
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

# 1.5 — Criptografia para web

Subtask do projeto TCC — Engenharia Criptográfica

## 📚 Pesquisa

A criptografia aplicada a aplicações web é um campo amplo que exige compreensão de quando usar cada técnica. TLS e HTTPS protegem os dados enquanto viajam entre o cliente e o servidor. Hashing com bcrypt é a forma correta de armazenar senhas — nunca em texto puro — pois é irreversível e resistente a ataques de força bruta. JWT (JSON Web Tokens) permite autenticação stateless, onde o servidor não precisa armazenar sessões. OAuth2 padroniza a autorização de aplicações de terceiros. Criptografia simétrica e assimétrica protegem dados sensíveis em repouso. O ponto fundamental é que cada tipo de dado exige uma proteção específica, e essa escolha é feita na fase de design, não como um acréscimo posterior. A tabela que mapeia tipo de dado → tipo de proteção é a materialização dessa decisão.

## 🔧 Ferramentas relevantes

Caddy (TLS/HTTPS automático), bcrypt (hashing de senhas), JWT (autenticação stateless), Semgrep (validação de uso correto de criptografia no código)