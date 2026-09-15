---
pm-task: true
projectId: "3lr4d144mu1rhrgp"
parentId: "3lr4d144mu1rhrgp"
id: "fase-2-design"
title: "Fase 2 — Design e Arquitetura"
type: task
status: backlog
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

## Afazeres

- [ ] 2.1 Desenhar diagrama ER: entidades, atributos, relações + dados sensíveis identificados
- [ ] 2.2 Desenhar diagrama de camadas: frontend → backend → banco → segurança
- [ ] 2.3 Definir protocolos de segurança: TLS, HSTS, CSP, CORS, rate limiting
- [ ] 2.4 Desenhar fluxo de autenticação: login, registro, reset de senha, roles/permissions
- [ ] 2.5 Fazer wireframes: login, dashboard, perfil, configurações — testar com 2-3 pessoas
- [ ] 2.6 Documentar plano de criptografia: onde hash, onde encrypt, onde JWT, onde TLS
- [ ] 2.7 Listar endpoints: método, URL, parâmetros, resposta + roles de acesso + validações
- [ ] 2.8 Validar: todos os 7 checkpoints passam?

## Ponto de Revisão

- [ ] Modelagem: diagrama reflete tudo que o usuário precisa? Dados sensíveis protegidos?
- [ ] Arquitetura: cada camada tem fronteira clara? Segurança em cada camada?
- [ ] Protocolos: todos os headers listados? HTTPS obrigatório?
- [ ] Autenticação: login funciona? Senhas hasheadas? Tokens com expiração?
- [ ] UX: telas intuitivas? Segurança visível sem ser assustadora?
- [ ] Criptografia: cada tipo de dado tem proteção correta? Chaves seguras?
- [ ] APIs: todos endpoints têm validação de input? Roles definidas?

**Se algo estiver vago → volta à task e refaça ANTES de implementar.**

## Entregáveis
- Diagrama ER
- Diagrama de arquitetura
- Checklist de protocolos de segurança
- Fluxos de autenticação (papel + código)
- Wireframes validados com usuários
- Plano de criptografia
- Contratos de API (Swagger/OpenAPI)
