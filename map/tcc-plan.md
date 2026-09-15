---
tags: [tcc, planning, roadmap, milestones, tasks]
type: note
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: human
source: human
status: active
confidence: high
last_verified: 2026-09-15
token_policy: summary-first
---

# Planejamento TCC — Engenharia Criptográfica

> **Escopo**: Aplicação web para cliente final, equilibrando os 3 pilares: **Segurança**, **Qualidade de Software** e **UX**
>
> **Filosofia central**: Security by Design + Shift-Left + DevSecOps — segurança desde o design, sem sacrificar qualidade ou experiência do usuário.
>
> **Referência de conceitos**: SDLC, Security by Design, DevSecOps, Shift-Left, SDLC (6 fases)

---

## Pilares do TCC

| Pilar | Princípio | Como se aplica |
|-------|-----------|----------------|
| **Segurança** | Security by Design + Shift-Left + DevSecOps | Criptografia desde o design, verificações no início do ciclo, segurança como responsabilidade de todos |
| **Qualidade** | SDLC completo + testes + código limpo | Cada fase do ciclo de vida validada, code quality tools, testes automatizados |
| **UX** | Usabilidade + acessibilidade + performance | Interface que não sacrifica segurança, fluxo intuitivo, feedback visual sem quebrar a segurança |

**O equilíbrio**: Segurança máxima SEM perder qualidade ou UX. Segurança "invisível" para o usuário — ele sente que o app é fácil de usar, mas está protegido.

---

## Estrutura do TCC (Blocos)

### BLOCO A — Fundamentação Teórica (15-20 dias)

**Finalidade**: Base teórica sólida sobre os pilares e conceitos do TCC.

| Task | Duração | Entregável | Dificuldade |
|------|---------|-----------|-------------|
| A1. Pesquisa sobre SDLC e suas fases | 2 dias | Resumo das 6 fases do SDLC aplicado ao projeto | Fácil |
| A2. Pesquisa sobre Security by Design | 2 dias | Texto: o que é, exemplos, por que é mais barato prevenir que corrigir | Fácil |
| A3. Pesquisa sobre DevSecOps | 2 dias | Texto: evolução DevOps → DevSecOps, integração segurança em todo ciclo | Fácil |
| A4. Pesquisa sobre Shift-Left | 2 dias | Texto: conceito, aplicação em segurança, benefícios | Fácil |
| A5. Pesquisa sobre criptografia aplicada a web apps | 3 dias | Resumo: TLS, hashing, JWT, OAuth2, encryptação simétrica/assimétrica | Média |
| A6. Pesquisa sobre UX e segurança conjunta | 2 dias | Texto: como implementar segurança sem piorar UX (ex: autenticação suave) | Média |
| A7. Estado da arte — TCCs relacionados | 3 dias | Review de 5-10 TCCs/projetos similares | Média |
| A8. Definição do escopo do sistema | 2 dias | Documento de visão: o que a app faz, quem são os usuários, requisitos | Média |
| **Entrega parcial A** | — | **Blocos A1-A8 consolidados** | — |

---

### BLOCO B — Design e Arquitetura (15-20 dias)

**Finalidade**: Projetar a aplicação pensando em segurança desde a base, com qualidade e UX em mente.

| Task | Duração | Entregável | Dificuldade |
|------|---------|-----------|-------------|
| B1. Modelagem de dados e diagrama ER | 3 dias | Diagrama ER + descrição de entidades e relações | Média |
| B2. Arquitetura do sistema (camadas) | 3 dias | Diagrama de arquitetura: frontend, backend, banco, segurança | Média |
| B3. Definição de protocolos de segurança | 3 dias | TLS, HSTS, CSP headers, CORS policy, rate limiting | Média |
| B4. Design de autenticação e autorização | 3 dias | Fluxo de login, registro, reset de senha, roles/permissions, OAuth2/JWT | Média |
| B5. Design de UX/UI (wireframes) | 3 dias | Telas: login, dashboard, perfil, configurações — com foco em UX segura | Média |
| B6. Plano de criptografia (onde e como) | 3 dias | Onde usar hash vs encrypt, onde usar JWT, chaves gerenciamento | Média |
| B7. Definição de APIs e contratos | 2 dias | Endpoints REST, modelos de request/response, validações | Fácil |
| **Entrega parcial B** | — | **Blocos B1-B7 consolidados** | — |

---

### BLOCO C — Implementação (30-40 dias)

**Finalidade**: Codificar a aplicação aplicando Security by Design e DevSecOps.

#### C1 — Backend e Infraestrutura (12-15 dias)

| Task | Duração | Entregável | Dificuldade |
|------|---------|-----------|-------------|
| C1.1. Setup do projeto (framework, dependências) | 2 dias | Projeto inicial configurado com ferramentas de qualidade | Fácil |
| C1.2. Configuração de segurança base (headers, TLS) | 2 dias | Headers de segurança, CORS, HSTS, CSP | Média |
| C1.3. Modelagem do banco de dados | 3 dias | Schema do banco com migrations | Média |
| C1.4. Sistema de autenticação (login, registro, JWT) | 4 dias | Auth completo com hash de senhas, tokens, refresh tokens | Média |
| C1.5. Autorização e roles | 3 dias | Middleware de permissões por role | Média |
| C1.6. APIs CRUD com validação | 3 dias | Endpoints funcionais com validação de input | Média |
| C1.7. Criptografia de dados sensíveis | 2 dias | Dados pessoais encryptados em repouso | Média |
| **Entrega parcial C1** | — | **Backend funcional com segurança base** | — |

#### C2 — Frontend e UX (10-12 dias)

| Task | Duração | Entregável | Dificuldade |
|------|---------|-----------|-------------|
| C2.1. Setup frontend + design system | 2 dias | Projeto frontend com componentes base | Fácil |
| C2.2. Telas de autenticação (login, registro) | 3 dias | Telas com UX fluida, feedback visual, validação inline | Média |
| C2.3. Dashboard e páginas principais | 4 dias | Interface funcional com navegação intuitiva | Média |
| C2.4. Feedback de segurança ao usuário | 2 dias | Mensagens claras quando segurança é exigida (2FA, senha forte) | Média |
| C2.5. Acessibilidade (a11y) básica | 2 dias | Teclado, leitor de tela, contraste | Fácil |
| **Entrega parcial C2** | — | **Frontend funcional com UX segura** | — |

#### C3 — Segurança Avançada (8-10 dias)

| Task | Duração | Entregável | Dificuldade |
|------|---------|-----------|-------------|
| C3.1. Input validation e sanitização | 2 dias | Proteção contra XSS, SQL injection, CSRF | Média |
| C3.2. Rate limiting e proteção contra abuso | 2 dias | Throttling, bloqueio de IP, CAPTCHA quando necessário | Média |
| C3.3. Logging de segurança e auditoria | 2 dias | Logs de ações sensíveis, tentativas de login falhas | Média |
| C3.4. HTTPS obrigatório e HSTS | 1 dia | Configuração de TLS em toda a aplicação | Fácil |
| C3.5. Testes de penetração básicos | 2-3 dias | OWASP ZAP scan, identificação e correção de vulnerabilidades | Média |
| **Entrega parcial C3** | — | **Camada de segurança aplicada** | — |
| **Entrega parcial C** | — | **Blocos C1-C3 consolidados** | — |

---

### BLOCO D — Testes e Qualidade (15-20 dias)

**Finalidade**: Garantir qualidade de software sem comprometer segurança ou UX.

| Task | Duração | Entregável | Dificuldade |
|------|---------|-----------|-------------|
| D1. Testes unitários (backend + frontend) | 5 dias | Cobertura de código com testes unitários | Média |
| D2. Testes de integração | 3 dias | Fluxos completos: login → ação → logout | Média |
| D3. Testes de segurança automatizados | 3 dias | SAST (Semgrep), testes de vulnerabilidades comuns | Média |
| D4. Testes de performance e carga | 2 dias | Resposta sob carga, verificação de degradação | Média |
| D5. Testes de UX (usabilidade) | 2 dias | Feedback de usuários reais na interface | Média |
| D6. Code review e refatoração | 2 dias | Revisão de código, correção de problemas encontrados | Fácil |
| D7. Configuração de CI/CD pipeline | 1 dia | Pipeline automático com testes e deploy | Fácil |
| **Entrega parcial D** | — | **Suite de testes completa** | — |

---

### BLOCO E — Documentação e Apresentação (10-15 dias)

**Finalidade**: Consolidar todo o trabalho em formato de TCC e apresentação.

| Task | Duração | Entregável | Dificuldade |
|------|---------|-----------|-------------|
| E1. Redação do TCC (introdução, fundamentação) | 3 dias | Texto acadêmico dos blocos A e B | Média |
| E2. Redação do TCC (implementação e resultados) | 3 dias | Texto acadêmico dos blocos C e D | Média |
| E3. Redação do TCC (conclusão e referências) | 2 dias | Conclusão, lições aprendidas, referências ABNT | Média |
| E4. Diagramas e figuras do TCC | 2 dias | Gráficos de arquitetura, fluxo de segurança, resultados | Fácil |
| E5. Revisão e formatação final | 2 dias | Formatação ABNT, revisão de referências | Fácil |
| E6. Apresentação oral (slides) | 1 dia | Slides da defesa | Fácil |
| **Entrega final** | — | **TCC completo + apresentação** | — |

---

## Linha do Tempo Geral (90-100 dias úteis)

```
Semana  1-3  ████  BLOCO A — Fundamentação Teórica
Semana  4-6  ████  BLOCO B — Design e Arquitetura
Semana  7-12 ████████  BLOCO C — Implementação (C1→C2→C3)
Semana 13-15 ████  BLOCO D — Testes e Qualidade
Semana 16-18 ███  BLOCO E — Documentação e Apresentação
```

| Fase | Início | Término | Dias úteis |
|------|--------|---------|------------|
| A — Fundamentação | Semana 1 | Semana 3 | 15-20 dias |
| B — Design/Arquitetura | Semana 4 | Semana 6 | 15-20 dias |
| C — Implementação | Semana 7 | Semana 12 | 30-40 dias |
| D — Testes/Qualidade | Semana 13 | Semana 15 | 15-20 dias |
| E — Documentação | Semana 16 | Semana 18 | 10-15 dias |
| **Total** | — | — | **90-100 dias** |

---

## Dificuldades Previstas e Mitigações

| Dificuldade | Onde pode aparecer | Mitigação |
|-------------|-------------------|-----------|
| **Equilibrar segurança sem perder UX** | Blocos B5 e C2 | UX pesquisa desde o design; testes com usuários reais |
| **Implementar criptografia corretamente** | Bloco C3 | Usar libs consolidadas (bcrypt, JWT padrão); não reinventar |
| **Testes de segurança encontrarem muitos bugs** | Bloco D3 | Shift-left: corrigir no código, não em produção |
| **Gerenciar tempo de implementação** | Bloco C | Cada sub-task é 2-4 dias; se não der, priorizar |
| **Documentação acadêmica (ABNT)** | Bloco E | Seguir template; referências organizadas desde o início |
| **Integração frontend-backend segura** | Bloco C | APIs bem definidas no B7; CORS configurado |
| **Manter DevSecOps funcionando** | Bloco C e D | CI/CD com testes automáticos; não pular etapas |

---

## Ferramentas do Catálogo Relevantes para o TCC

### Segurança
- **Trivy** → Scanner de vulnerabilidades em containers e deps
- **Semgrep** → SAST rápido para encontrar bugs e padrões de segurança
- **OWASP ZAP** → Scanner DAST para aplicações web
- **Gitleaks** → Detectar secrets acidentalmente commitados
- **Caddy/Traefik** → HTTPS automático e headers de segurança

### Qualidade
- **Ruff** → Linter/formatter Python (ou Biome para JS/TS)
- **Playwright** → Testes E2E e automação browser
- **Vitest** → Test runner moderno
- **Testcontainers** → Testes de integração com banco real
- **Semgrep** → Code quality e security checks

### UX
- **Penpot** → Design/prototipação colaborativa para wireframes
- **Playwright** → Testes de usabilidade e automação

### Infra e Deploy
- **Coolify/Dokploy** → PaaS self-hosted para deploy
- **Caddy** → HTTPS automático
- **MinIO** → Object storage se necessário

### Observabilidade
- **Grafana** → Dashboard de métricas e logs
- **PostHog** → Analytics do produto (como o usuário usa a app)

---

## Princípios a Seguir ao Longo do TCC

1. **Security by Design**: Criptografia e segurança desde o primeiro commit, não como "acréscimo" final
2. **Shift-Left**: Testes e verificações de segurança ocorrem no início do ciclo (no design, não na entrega)
3. **DevSecOps**: Segurança é de todos, não só de um "time de segurança" separado
4. **UX sem concessões**: Segurança implementada de forma invisível para o usuário final (autenticação suave, feedback visual claro)
5. **Qualidade como processo**: Cada fase do SDLC validada com testes, code review e métricas
6. **Documentação como hábito**: Decisões tomadas no dia são registradas naquele dia (journal/daily notes)

---

> **Nota**: Cada task de 2-5 dias é deliberadamente simples para manter o ritmo sem sobrecarregar. O segredo do TCC é consistência diária, não esforço pontual de última hora.
