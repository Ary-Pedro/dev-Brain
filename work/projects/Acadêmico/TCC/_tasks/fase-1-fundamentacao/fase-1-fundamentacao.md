---
pm-task: true
projectId: "3lr4d144mu1rhrgp"
parentId: "3lr4d144mu1rhrgp"
id: "fase-1-fundamentacao"
title: "Fase 1 — Fundamentação Teórica"
type: task
status: pending
priority: high
start: "2026-09-20"
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
subtaskIds: ["1.1", "1.2", "1.3", "1.4", "1.5", "1.6", "1.7"]
dependencies: ["fase-0-preparacao"]
createdAt: "2026-09-15T00:00:00.000Z"
updatedAt: "2026-09-15T00:00:00.000Z"
completed: ""
---

# Fase 1 — Fundamentação Teórica

## Objetivo
Base intelectual para justificar TODAS as decisões técnicas do TCC.

## Tasks

### 1.1 — SDLC e o Ciclo de Vida do Software (2 dias)
- **Estudar**: 6 fases do SDLC: Levantamento → Design → Implementação → Testes → Deploy → Manutenção
- **Aplicar**: Para cada fase, escrever como SE APLICA ao projeto
- **Entregável**: Tabela: 6 fases × aplicação no projeto
- **Prática**: Mapear onde cada fase entra no fluxo real

### 1.2 — Security by Design (2 dias)
- **Estudar**: Filosofia de projetar segurança desde o primeiro dia
- **Aplicar**: Para cada decisão de design, perguntar: "é seguro por design?"
- **Entregável**: Texto + 3 exemplos de decisões de design do projeto que seguem essa filosofia
- **Prática**: Analisar 3 decisões de design: seguro por design ou segurança adicionada depois?

### 1.3 — DevSecOps (2 dias)
- **Estudar**: Evolução DevOps → DevSecOps. Segurança como responsabilidade de todos
- **Aplicar**: Mapear quem faz o quê em cada etapa
- **Entregável**: Diagrama: quem faz o quê em cada etapa
- **Prática**: Diagrama mostrando onde a segurança entra em cada etapa

### 1.4 — Shift-Left (2 dias)
- **Estudar**: Mover verificações de segurança para o início do ciclo
- **Aplicar**: Onde no projeto é possível "shiftar" verificações para o início?
- **Entregável**: Texto + diagrama: onde era antes vs. onde é agora
- **Prática**: Para cada fase do SDLC: marcar "verificação aqui?" ou "poderia ter verificado aqui?"

### 1.5 — Criptografia Aplicada a Web (3 dias)
- **Estudar**: TLS/HTTPS, hashing (bcrypt), JWT, OAuth2, simétrica vs. assimétrica
- **Aplicar**: Para cada tipo de dado na app, definir: qual proteção usar?
- **Entregável**: Tabela: tipo de dado → tipo de proteção → justificativa
- **Prática**: Implementar login com bcrypt + JWT (mesmo que teste)

### 1.6 — UX e Segurança Juntas (2 dias)
- **Estudar**: Como implementar segurança sem frustrar o usuário
- **Aplicar**: Exemplos: login social (seguro + fácil), feedback informativo
- **Entregável**: Texto + 5 situações onde segurança e UX entram em conflito + solução para cada
- **Prática**: Listar 5 conflitos segurança vs. UX e como resolver cada um

### 1.7 — Estado da Arte (3 dias)
- **Estudar**: 5-10 TCCs/projetos sobre segurança em web apps
- **Aplicar**: O que cada um fez de certo/errado? O que seu projeto faz diferente?
- **Entregável**: Tabela comparativa dos trabalhos relacionados
- **Prática**: Escrever: "o que torna meu TCC diferente dos outros?"

## ✅ PONTO DE REVISÃO 1

1. SDLC: Consigo explicar cada fase aplicada ao MEU projeto?
2. Security by Design: Consigo apontar 3 decisões que seguem essa filosofia?
3. DevSecOps: Consigo desenhar quem faz o quê em cada etapa?
4. Shift-Left: Consigo mostrar onde a segurança entrou ANTES do código?
5. Criptografia: Consigo justificar por que uso hash vs encrypt para senhas?
6. UX: Consigo listar 3 tradeoffs segurança vs. UX e como resolveu cada um?
7. Inovação: Consigo responder "o que torna meu projeto diferente?"

**Se qualquer resposta for "não" → volta à task correspondente, refaça, re-teste.**

## Documentação Gerada
- Tabelas SDLC aplicadas ao projeto
- Textos fundamentais (1.1-1.6)
- Diagrama de fluxo de segurança
- Tabela de dados × proteção
- Estado da arte comparativo
- Definição da inovação do TCC
