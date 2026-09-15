---
type: task
parent: "[[work/projects/Acadêmico/TCC/TCC]]"
phase: fase-4-testes-qualidade
tags: [tcc, testes, qualidade, codereview]
status: pending
priority: high
duration: "18 dias"
---

# Fase 4 — Testes e Qualidade

## Objetivo
Validar que a aplicação é segura, funciona bem e tem boa UX.

## Tasks

### 4.1 — Testes Unitários (5 dias)
- **Fazer**: Testes unitários backend + frontend
- **Qualidade**: Cobertura de código > 80%
- **Prática**: Testar login (correto/incorreto, usuário existe/não existe)
- **Duração**: 5 dias

### 4.2 — Testes de Integração (3 dias)
- **Fazer**: Fluxos completos: login → ação → logout
- **Qualidade**: Fluxo inteiro funciona do início ao fim
- **Prática**: Simular caminho de usuário real
- **Duração**: 3 dias

### 4.3 — Testes de Segurança Automatizados (3 dias)
- **Fazer**: SAST (Semgrep), análise de dependências (Trivy)
- **Segurança**: Nenhuma vulnerabilidade crítica? Dependencies atualizadas?
- **Prática**: Analisar cada alerta: ignorar (justificado) ou corrigir
- **Duração**: 3 dias

### 4.4 — Testes de Performance (2 dias)
- **Fazer**: Testar sob carga: usuários simultâneos, tempo de resposta
- **Qualidade**: App não degrada com 50+ usuários simultâneos?
- **Prática**: Testar com crescente número de usuários
- **Duração**: 2 dias

### 4.5 — Testes de UX / Usabilidade (2 dias)
- **Fazer**: Teste com usuários reais: "use o app sem instrução"
- **UX**: Observar onde travam, anotar problemas
- **Prática**: Testar com 3-5 pessoas, documentar cada problema
- **Duração**: 2 dias

### 4.6 — Code Review e Refatoração (2 dias)
- **Fazer**: Revisar todo o código, corrigir problemas
- **Qualidade**: Código legível, funções pequenas, sem duplicação
- **Prática**: Revisar cada arquivo: "alguém que não conhece o projeto entende?"
- **Duração**: 2 dias

### 4.7 — CI/CD Pipeline (1 dia)
- **Fazer**: Pipeline automático: push → testes → deploy
- **Qualidade**: Toda mudança passa por testes automáticos?
- **Prática**: Fazer um commit e verificar se o pipeline roda tudo sozinho
- **Duração**: 1 dia

## ✅ PONTO DE REVISÃO 4

1. Testes unitários: Cobertura >80%? Testes passando?
2. Testes de integração: Fluxo inteiro funciona?
3. Testes de segurança: Nenhuma vulnerabilidade crítica? Dependencies atualizadas?
4. Performance: App não degrada com carga razoável?
5. UX: Usuários reais conseguem usar sem ajuda?
6. Code review: Código legível? Sem duplicação? Funções pequenas?
7. CI/CD: Todo push roda testes automaticamente?

**Se algo falhar → corrigir antes da documentação.**

## Documentação Gerada
- Resultados de testes (screenshots, relatórios)
- Relatório de cobertura
- Resultados SAST/Trivy + correções
- Relatório de usabilidade com usuários reais
- Configuração do CI/CD
- Lista de lições aprendidas durante os testes
