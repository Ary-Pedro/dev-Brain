---
pm-project: true
id: "3lr4d144mu1rhrgp"
title: "TCC — Engenharia Criptográfica"
description: "Aplicação web para cliente final equilibrando Segurança, Qualidade de Software e UX. Security by Design + Shift-Left + DevSecOps."
color: "#8b72be"
icon: "lucide-shield-check"
taskIds: ["fase-0-preparacao", "fase-1-fundamentacao", "fase-2-design-arquitetura", "fase-3-implementacao", "fase-4-testes-qualidade", "fase-5-documentacao"]
parent: "[[work/projects/Acadêmico/Acadêmico]]"
customFields:
  - name: "pilares"
    value: "Segurança · Qualidade · UX"
  - name: "metodologia"
    value: "Security by Design + Shift-Left + DevSecOps"
  - name: "escopo"
    value: "Aplicação web para cliente final"
  - name: "stack"
    value: ""
teamMembers: ["[[pedro cezar]]", "pedro vinicius"]
savedViews: []
createdAt: "2026-09-14T21:35:24.745Z"
updatedAt: "2026-09-15T00:00:00.000Z"
---

# TCC — Engenharia Criptográfica

## Resumo

Aplicação web para cliente final onde o objetivo é implementar **segurança máxima sem sacrificar qualidade de software nem experiência do usuário**.

## Três Pilares

| Pilar | Princípio | Como aplicar |
|-------|-----------|--------------|
| 🔒 Segurança | Security by Design · Shift-Left · DevSecOps | Criptografia desde o design, verificações no início do ciclo |
| ✅ Qualidade | SDLC completo · testes · código limpo | Cada fase validada com testes e code review |
| 🎨 UX | Usabilidade · acessibilidade · performance | Interface segura que o usuário acha fácil |

## Equilíbrio

> Segurança máxima SEM perder qualidade ou UX. Segurança "invisível" — o usuário sente que o app é fácil de usar, mas está protegido.

## Fases (6 blocos)

1. **Fase 0** — Preparação
2. **Fase 1** — Fundamentação Teórica
3. **Fase 2** — Design e Arquitetura
4. **Fase 3** — Implementação (Backend + Frontend + Segurança)
5. **Fase 4** — Testes e Qualidade
6. **Fase 5** — Documentação e Apresentação

## Pontos de Revisão

Cada fase tem um **ponto de revisão obrigatório** antes de avançar. Se não passar, volta e corrige.

## Documentação

- `tcc-plan.md` — Plano detalhado com tasks, revisões e fluxo
- `_tasks/` — Tasks individuais organizadas por fase

## Ferramentas Relevantes (do catálogo)

**Segurança**: Trivy, Semgrep, OWASP ZAP, Gitleaks, Caddy
**Qualidade**: Ruff/Biome, Playwright, Vitest, Testcontainers, Semgrep
**UX**: Penpot, Playwright
**Infra**: Coolify/Dokploy, Caddy, MinIO
**Observabilidade**: Grafana, PostHog
