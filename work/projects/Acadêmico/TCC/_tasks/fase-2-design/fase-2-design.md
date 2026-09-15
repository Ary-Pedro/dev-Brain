---
pm-task: true
projectId: "3lr4d144mu1rhrgp"
parentId: "3lr4d144mu1rhrgp"
id: "fase-2-design"
title: "Fase 2 — Design e Arquitetura"
type: task
status: pending
priority: high
start: "2026-09-25"
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
subtaskIds: ["2.1", "2.2", "2.3", "2.4", "2.5", "2.6", "2.7"]
dependencies: ["fase-1-fundamentacao"]
createdAt: "2026-09-15T00:00:00.000Z"
updatedAt: "2026-09-15T00:00:00.000Z"
completed: ""
---

# Fase 2 — Design e Arquitetura

## Objetivo
Projetar a aplicação inteira no papel antes de escrever código.

## Tasks

### 2.1 — Modelagem de Dados (3 dias)
- **Fazer**: Diagrama ER com entidades, atributos, relações
- **Segurança**: Que dados são sensíveis? Precisam de encrypt? Qual nível?
- **Prática**: Desenhar no papel/Penpot + codificar como migration

### 2.2 — Arquitetura do Sistema (3 dias)
- **Fazer**: Diagrama de camadas: frontend → backend → banco → segurança
- **Segurança**: Onde ficam as validações? Os secrets? Comunicação frontend-backend?
- **Prática**: Diagrama + 1 parágrafo sobre cada camada

### 2.3 — Protocolos de Segurança (3 dias)
- **Fazer**: TLS, HSTS, CSP, CORS, rate limiting
- **Segurança**: Checklist de headers de segurança obrigatórios
- **Prática**: Configurar o projeto com todos os headers desde o primeiro dia

### 2.4 — Autenticação e Autorização (3 dias)
- **Fazer**: Fluxo completo: login, registro, reset de senha, roles/permissions
- **Segurança**: Como senhas são guardadas? Tokens gerados? Quem acessa o quê?
- **Prática**: Desenhar no papel cada fluxo + implementar backend do login

### 2.5 — Design de UX/UI (3 dias)
- **Fazer**: Wireframes: login, dashboard, perfil, configurações
- **UX**: Cada tela deve ser clara sobre segurança sem ser assustadora
- **Prática**: Testar wireframes com 2-3 pessoas: "o que entendeu como seguro aqui?"

### 2.6 — Plano de Criptografia (3 dias)
- **Fazer**: Documento: onde usar hash vs encrypt vs JWT vs TLS
- **Segurança**: Onde ficam as chaves? Quem tem acesso? Como rotacionar?
- **Prática**: Implementar 1 exemplo de cada tipo de proteção em código

### 2.7 — Definição de APIs (2 dias)
- **Fazer**: Listar endpoints: método, URL, parâmetros, resposta
- **Segurança**: Cada endpoint: qual role pode acessar? Inputs validados?
- **Prática**: Usar Swagger/OpenAPI para documentar os contratos

## ✅ PONTO DE REVISÃO 2

1. Modelagem: O diagrama reflete tudo que o usuário precisa? Dados sensíveis protegidos?
2. Arquitetura: Cada camada tem fronteira clara? Segurança em cada camada?
3. Protocolos: Todos os headers listados? HTTPS obrigatório?
4. Autenticação: Login funciona? Senhas hasheadas? Tokens com expiração?
5. UX: Telas intuitivas? Segurança visível sem ser assustadora?
6. Criptografia: Cada tipo de dado tem proteção correta? Chaves seguras?
7. APIs: Todos endpoints têm validação de input? Roles definidas?

**Se algo estiver vago → volta à task e refaça ANTES de implementar.**

## Documentação Gerada
- Diagrama ER
- Diagrama de arquitetura
- Checklist de protocolos de segurança
- Fluxos de autenticação (papel + código)
- Wireframes validados com usuários
- Plano de criptografia (documento)
- Contratos de API (Swagger/OpenAPI)
