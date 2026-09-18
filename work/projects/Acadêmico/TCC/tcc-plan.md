---
type: planning
parent: "[[work/projects/Acadêmico/TCC/TCC]]"
tags: [tcc, plan, tasks, workflow, checkpoints]
scope: project
brain_policy: dev-brain
write_policy: dev-brain-only
audience: human
source: human
status: active
confidence: high
last_verified: 2026-09-15
---

# TCC — Planejamento de Execução

> ⚠️ **DESATUALIZADO — não seguir sem reescrever.** Este roadmap descreve *construir uma aplicação web genérica* (login, dashboard, roles, a11y). O objeto real do TCC é outro: arquitetura de um pipeline que lê evidência de teste com IA — ver [[00-tese-e-escopo]].
> O que ainda vale aqui: a **disciplina de execução** (fases com gate obrigatório, prática > teoria, documentar decisão no dia). O que precisa mudar: as fases devem seguir o ciclo **DSR** (identificar problema → definir objetivos → projetar artefato → demonstrar → avaliar → comunicar), não o SDLC de um app comercial.

> **Projeto**: Aplicação web para cliente final
> **Pilares**: 🔒 Segurança · ✅ Qualidade · 🎨 UX
> **Filosofia**: Security by Design · Shift-Left · DevSecOps
>
> Mapa de execução do começo ao fim. Cada task tem um ponto de revisão. Não avance sem passar pela revisão.

---

## Fluxo de Execução

```
PREPARAÇÃO → FUNDAMENTAÇÃO → DESIGN → IMPLEMENTAÇÃO → TESTES → DOCUMENTAÇÃO
    ↓            ↓              ↓          ↓               ↓          ↓
[Pontos de    [Ponto de    [Ponto de  [Ponto de      [Ponto de  [Ponto de
 Revisão 0]   Revisão 1]   Revisão 2] Revisão 3A/  Revisão 4] Revisão 5]
                          3B/3C]
```

Cada fase segue: **Task → Prática → Ponto de Revisão → Ajusta → Próxima**

---

## FASE 0 — Preparação

**Finalidade**: Definir o que vai ser construído e por quê.

| Task | Como executar | Duração | Prática | Ponto de segurança |
|------|---------------|---------|---------|-------------------|
| 0.1 Definir o problema | Escrever 1 parágrafo sem jargão técnico | 1 dia | ✍️ Escrita | O problema é claro para um leigo? |
| 0.2 Mapear os usuários | Listar 3 perfis com medos e necessidades | 1 dia | 🧠 Personas | Usuários pensados com seus medos? |
| 0.3 Listar funcionalidades mínimas (MVP) | Priorizar: essencial vs. legal | 1 dia | 📋 Priorização | MVP tem menos de 5 funcionalidades? |
| 0.4 Definir os 3 pilares do projeto | Escrever o que cada pilar significa AQUI | 1 dia | 🎯 Escopo | Os pilares são específicos para este projeto? |
| 0.5 Escolher stack tecnológica | Justificar por que essa stack | 1 dia | 🔍 Pesquisa | A stack faz sentido com o que sabe? |

### ✅ PONTO DE REVISÃO 0

- [ ] Problema claro para explicar a um leigo?
- [ ] Usuários mapeados com medos e frustrações?
- [ ] MVP com menos de 5 funcionalidades?
- [ ] Stack escolhida faz sentido com o que domina?
- [ ] Os 3 pilares estão definidos para ESTE projeto?

**Se não → volte à task e refaça.**

### 📌 Documentação
- Documento de visão (1-2 páginas)
- Lista de personas
- Lista de funcionalidades priorizadas

---

## FASE 1 — Fundamentação Teórica

**Finalidade**: Base intelectual para justificar TODAS as decisões técnicas do TCC.

### Task 1.1 — SDLC e o Ciclo de Vida do Software

| Elemento | Detalhe |
|----------|---------|
| Estudar | 6 fases do SDLC: Levantamento → Design → Implementação → Testes → Deploy → Manutenção |
| Aplicar | Para cada fase, escrever como SE APLICA ao projeto |
| Entregável | Tabela: 6 fases × aplicação no projeto |
| Prática | Mapear onde cada fase entra no fluxo real |
| Duração | 2 dias |

### Task 1.2 — Security by Design

| Elemento | Detalhe |
|----------|---------|
| Estudar | Filosofia de projetar segurança desde o primeiro dia |
| Aplicar | Para cada decisão de design, perguntar: "é seguro por design?" |
| Entregável | Texto + 3 exemplos de decisões de design do projeto que seguem essa filosofia |
| Prática | Analisar 3 decisões de design: seguro por design ou segurança adicionada depois? |
| Duração | 2 dias |

### Task 1.3 — DevSecOps

| Elemento | Detalhe |
|----------|---------|
| Estudar | Evolução DevOps → DevSecOps. Segurança como responsabilidade de todos |
| Aplicar | Mapear quem faz o quê em cada etapa |
| Entregável | Diagrama: quem faz o quê em cada etapa do fluxo |
| Prática | Diagrama mostrando onde a segurança entra em cada etapa |
| Duração | 2 dias |

### Task 1.4 — Shift-Left

| Elemento | Detalhe |
|----------|---------|
| Estudar | Mover verificações de segurança para o início do ciclo |
| Aplicar | Onde no projeto é possível "shiftar" verificações para o início? |
| Entregável | Texto + diagrama: onde era antes vs. onde é agora |
| Prática | Para cada fase do SDLC: marcar "verificação aqui?" ou "poderia ter verificado aqui?" |
| Duração | 2 dias |

### Task 1.5 — Criptografia Aplicada a Web

| Elemento | Detalhe |
|----------|---------|
| Estudar | TLS/HTTPS, hashing (bcrypt), JWT, OAuth2, simétrica vs. assimétrica |
| Aplicar | Para cada tipo de dado na app, definir: qual proteção usar? |
| Entregável | Tabela: tipo de dado → tipo de proteção → justificativa |
| Prática | Implementar login com bcrypt + JWT (mesmo que teste) |
| Duração | 3 dias |

### Task 1.6 — UX e Segurança Juntas

| Elemento | Detalhe |
|----------|---------|
| Estudar | Como implementar segurança sem frustrar o usuário |
| Aplicar | Exemplos: login social (seguro + fácil), feedback informativo |
| Entregável | Texto + 5 situações onde segurança e UX entram em conflito + solução |
| Prática | Listar 5 conflitos segurança vs. UX e como resolver cada um |
| Duração | 2 dias |

### Task 1.7 — Estado da Arte

| Elemento | Detalhe |
|----------|---------|
| Estudar | 5-10 TCCs/projetos sobre segurança em web apps |
| Aplicar | O que cada um fez de certo/errado? O que seu projeto faz diferente? |
| Entregável | Tabela comparativa dos trabalhos relacionados |
| Prática | Escrever: "o que torna meu TCC diferente dos outros?" |
| Duração | 3 dias |

### ✅ PONTO DE REVISÃO 1

1. SDLC: Consigo explicar cada fase aplicada ao MEU projeto?
2. Security by Design: Consigo apontar 3 decisões que seguem essa filosofia?
3. DevSecOps: Consigo desenhar quem faz o quê em cada etapa?
4. Shift-Left: Consigo mostrar onde a segurança entrou ANTES do código?
5. Criptografia: Consigo justificar por que uso hash vs encrypt para senhas?
6. UX: Consigo listar 3 tradeoffs segurança vs. UX e como resolveu cada um?
7. Inovação: Consigo responder "o que torna meu projeto diferente?"

**Se qualquer resposta for "não" → volte à task correspondente, refaça, re-teste.**

### 📌 Documentação
- Tabelas SDLC aplicadas ao projeto
- Textos fundamentais (A1-A6)
- Diagrama de fluxo de segurança
- Tabela de dados × proteção
- Estado da arte comparativo
- Definição da inovação do TCC

---

## FASE 2 — Design e Arquitetura

**Finalidade**: Projetar a aplicação inteira no papel antes de escrever código.

### Task 2.1 — Modelagem de Dados

| Elemento | Detalhe |
|----------|---------|
| Fazer | Diagrama ER com entidades, atributos, relações |
| Segurança | Que dados são sensíveis? Precisam de encrypt? Qual nível? |
| Prática | Desenhar no papel/Penpot + codificar como migration |
| Duração | 3 dias |

### Task 2.2 — Arquitetura do Sistema

| Elemento | Detalhe |
|----------|---------|
| Fazer | Diagrama de camadas: frontend → backend → banco → segurança |
| Segurança | Onde ficam as validações? Os secrets? Comunicação frontend-backend? |
| Prática | Diagrama + 1 parágrafo sobre cada camada |
| Duração | 3 dias |

### Task 2.3 — Protocolos de Segurança

| Elemento | Detalhe |
|----------|---------|
| Fazer | TLS, HSTS, CSP, CORS, rate limiting |
| Segurança | Checklist de headers de segurança obrigatórios |
| Prática | Configurar o projeto com todos os headers desde o primeiro dia |
| Duração | 3 dias |

### Task 2.4 — Autenticação e Autorização

| Elemento | Detalhe |
|----------|---------|
| Fazer | Fluxo completo: login, registro, reset de senha, roles/permissions |
| Segurança | Como senhas são guardadas? Tokens gerados? Quem acessa o quê? |
| Prática | Desenhar no papel cada fluxo + implementar backend do login |
| Duração | 3 dias |

### Task 2.5 — Design de UX/UI

| Elemento | Detalhe |
|----------|---------|
| Fazer | Wireframes: login, dashboard, perfil, configurações |
| UX | Cada tela deve ser clara sobre segurança sem ser assustadora |
| Prática | Testar wireframes com 2-3 pessoas: "o que entendeu como seguro aqui?" |
| Duração | 3 dias |

### Task 2.6 — Plano de Criptografia

| Elemento | Detalhe |
|----------|---------|
| Fazer | Documento: onde usar hash vs encrypt vs JWT vs TLS |
| Segurança | Onde ficam as chaves? Quem tem acesso? Como rotacionar? |
| Prática | Implementar 1 exemplo de cada tipo de proteção em código |
| Duração | 3 dias |

### Task 2.7 — Definição de APIs

| Elemento | Detalhe |
|----------|---------|
| Fazer | Listar endpoints: método, URL, parâmetros, resposta |
| Segurança | Cada endpoint: qual role pode acessar? Inputs validados? |
| Prática | Usar Swagger/OpenAPI para documentar os contratos |
| Duração | 2 dias |

### ✅ PONTO DE REVISÃO 2

1. Modelagem: O diagrama reflete tudo que o usuário precisa? Dados sensíveis protegidos?
2. Arquitetura: Cada camada tem fronteira clara? Segurança em cada camada?
3. Protocolos: Todos os headers listados? HTTPS obrigatório?
4. Autenticação: Login funciona? Senhas hasheadas? Tokens com expiração?
5. UX: Telas intuitivas? Segurança visível sem ser assustadora?
6. Criptografia: Cada tipo de dado tem proteção correta? Chaves seguras?
7. APIs: Todos endpoints têm validação de input? Roles definidas?

**Se algo estiver vago → volte à task e refaça ANTES de implementar.**

### 📌 Documentação
- Diagrama ER
- Diagrama de arquitetura
- Checklist de protocolos de segurança
- Fluxos de autenticação (papel + código)
- Wireframes validados com usuários
- Plano de criptografia (documento)
- Contratos de API (Swagger/OpenAPI)

---

## FASE 3 — Implementação

**Finalidade**: Codificar a aplicação aplicando Security by Design e DevSecOps.

### Fase 3A — Backend

| Task | Segurança | Qualidade | UX | Duração |
|------|-----------|-----------|-----|---------|
| 3A.1 Setup do projeto (framework, dependências) | Headers de segurança configurados | Linter + formatter instalados | — | 2 dias |
| 3A.2 Banco de dados + migrations | Dados sensíveis com encrypt | Schema segue diagrama ER | — | 3 dias |
| 3A.3 Sistema de autenticação (bcrypt + JWT) | Senhas hasheadas, tokens com expiração | Login com todos os cenários testados | Feedback de erro claro | 4 dias |
| 3A.4 Autorização e roles | Middleware de permissões | Rota protegida, role verificada | — | 3 dias |
| 3A.5 APIs CRUD com validação | Todo input validado, XSS/SQLi prevenido | Cobertura de casos | Mensagens de erro informativas | 3 dias |
| 3A.6 Criptografia de dados sensíveis | Dados pessoais encryptados em repouso | Chaves gerenciadas corretamente | — | 2 dias |

#### ✅ PONTO DE REVISÃO 3A — Backend

- [ ] Setup: Linter/formatter funcionando? Estrutura segue o planejado?
- [ ] Banco: Schema corresponde ao diagrama ER? Dados sensíveis protegidos?
- [ ] Autenticação: Login funciona? Senhas hasheadas? Tokens com expiração?
- [ ] Autorização: Acesso negado com role errada? Middleware funciona?
- [ ] APIs: Todo input validado? Payloads maliciosos bloqueados?
- [ ] Criptografia: Dados sensíveis no banco estão encrypt?

**⚠️ Se backend não passar em todos → corrigir ANTES de frontend.**

### Fase 3B — Frontend e UX

| Task | Segurança | Qualidade | UX | Duração |
|------|-----------|-----------|-----|---------|
| 3B.1 Setup frontend | — | Componentes consistentes | Design system definido | 2 dias |
| 3B.2 Telas de autenticação | Validação frontend + backend | — | Feedback visual claro | 3 dias |
| 3B.3 Dashboard e páginas principais | Actions críticas têm confirmação | Navegação intuitiva | UX fluida | 4 dias |
| 3B.4 Feedback de segurança | Mensagens claras quando segurança é exigida | — | Não assustar, informar | 2 dias |
| 3B.5 Acessibilidade (a11y) | — | Funciona sem mouse | Teclado, leitor de tela, contraste | 2 dias |

#### ✅ PONTO DE REVISÃO 3B — Frontend

- [ ] Setup: Projeto funcional? Componentes consistentes?
- [ ] Autenticação: Login funciona? Validação frontend + backend?
- [ ] Dashboard: Navegação intuitiva? Sem instrução, alguém usa?
- [ ] Feedback de segurança: Mensagens claras e informativas?
- [ ] Acessibilidade: Funciona sem mouse? Contraste adequado?

**⚠️ Se UX falhar (pessoas não entendem) → refazer wireframes antes de avançar.**

### Fase 3C — Segurança Avançada

| Task | Segurança | Qualidade | UX | Duração |
|------|-----------|-----------|-----|---------|
| 3C.1 Validação de input e sanitização | XSS, SQLi, CSRF prevenidos | Proteção em todos os endpoints | — | 2 dias |
| 3C.2 Rate limiting e proteção | Throttling, bloqueio de IP | — | — | 2 dias |
| 3C.3 Logging e auditoria | Logs de ações sensíveis + tentativas falhas | Logs imutáveis? Acesso controlado? | — | 2 dias |
| 3C.4 HTTPS obrigatório | TLS em toda app, HSTS, redirect HTTP→HTTPS | — | — | 1 dia |
| 3C.5 Testes de penetração básicos | OWASP ZAP scan, vulnerabilidades encontradas/corrigidas | — | — | 3 dias |

#### ✅ PONTO DE REVISÃO 3C — Segurança

- [ ] Validação: Todos inputs validados? Payloads maliciosos bloqueados?
- [ ] Rate limiting: Acesso excessivo bloqueado? Login com erros limitado?
- [ ] Logging: Ações sensíveis geram log? Logs protegidos?
- [ ] HTTPS: Todo tráfego criptografado? Sem exceções?
- [ ] Pentest: OWASP ZAP não encontra vulnerabilidades críticas?

**⚠️ Se vulnerabilidades críticas → corrigir ANTES de testes.**

### 📌 Documentação da Implementação
- Código funcional (backend + frontend)
- Log de decisões técnicas (por que essa ferramenta, esse padrão)
- Results do OWASP ZAP + correções
- Screenshots de testes funcionando
- Logs de segurança gerados

---

## FASE 4 — Testes e Qualidade

**Finalidade**: Validar que a aplicação é segura, funciona bem e tem boa UX.

### Task 4.1 — Testes Unitários

| Elemento | Detalhe |
|----------|---------|
| Fazer | Testes unitários backend + frontend |
| Qualidade | Cobertura de código > 80% |
| Prática | Testar login (correto/incorreto, usuário existe/não existe) |
| Duração | 5 dias |

### Task 4.2 — Testes de Integração

| Elemento | Detalhe |
|----------|---------|
| Fazer | Fluxos completos: login → ação → logout |
| Qualidade | Fluxo inteiro funciona do início ao fim |
| Prática | Simular caminho de usuário real |
| Duração | 3 dias |

### Task 4.3 — Testes de Segurança Automatizados

| Elemento | Detalhe |
|----------|---------|
| Fazer | SAST (Semgrep), análise de dependências (Trivy) |
| Segurança | Nenhuma vulnerabilidade crítica? Dependencies atualizadas? |
| Prática | Analisar cada alerta: ignorar (justificado) ou corrigir |
| Duração | 3 dias |

### Task 4.4 — Testes de Performance

| Elemento | Detalhe |
|----------|---------|
| Fazer | Testar sob carga: usuários simultâneos, tempo de resposta |
| Qualidade | App não degrada com 50+ usuários simultâneos? |
| Prática | Testar com crescente número de usuários |
| Duração | 2 dias |

### Task 4.5 — Testes de UX (Usabilidade)

| Elemento | Detalhe |
|----------|---------|
| Fazer | Teste com usuários reais: "use o app sem instrução" |
| UX | Observar onde travam, anotar problemas |
| Prática | Testar com 3-5 pessoas, documentar cada problema |
| Duração | 2 dias |

### Task 4.6 — Code Review e Refatoração

| Elemento | Detalhe |
|----------|---------|
| Fazer | Revisar todo o código, corrigir problemas |
| Qualidade | Código legível, funções pequenas, sem duplicação |
| Prática | Revisar cada arquivo: "alguém que não conhece o projeto entende?" |
| Duração | 2 dias |

### Task 4.7 — CI/CD Pipeline

| Elemento | Detalhe |
|----------|---------|
| Fazer | Pipeline automático: push → testes → deploy |
| Qualidade | Toda mudança passa por testes automáticos? |
| Prática | Fazer um commit e verificar se o pipeline roda tudo sozinho |
| Duração | 1 dia |

### ✅ PONTO DE REVISÃO 4

1. Testes unitários: Cobertura >80%? Testes passando?
2. Testes de integração: Fluxo inteiro funciona?
3. Testes de segurança: Nenhuma vulnerabilidade crítica? Dependencies atualizadas?
4. Performance: App não degrada com carga razoável?
5. UX: Usuários reais conseguem usar sem ajuda?
6. Code review: Código legível? Sem duplicação? Funções pequenas?
7. CI/CD: Todo push roda testes automaticamente?

**Se algo falhar → corrigir antes da documentação.**

### 📌 Documentação
- Resultados de testes (screenshots, relatórios)
- Relatório de cobertura
- Resultados SAST/Trivy + correções
- Relatório de usabilidade com usuários reais
- Configuração do CI/CD
- Lista de lições aprendidas

---

## FASE 5 — Documentação e Apresentação

**Finalidade**: Transformar todo o trabalho em documento acadêmico e apresentação.

### Task 5.1 — Redação do TCC (Introdução + Fundamentação)

| Elemento | Detalhe |
|----------|---------|
| Fazer | Texto acadêmico: introdução do problema + revisão teórica (SDLC, Security by Design, DevSecOps, Shift-Left) |
| Prática | Escrever para leitor que NÃO conhece o tema |
| Duração | 3 dias |

### Task 5.2 — Redação do TCC (Metodologia + Implementação)

| Elemento | Detalhe |
|----------|---------|
| Fazer | Texto acadêmico: design, arquitetura, implementação, testes |
| Prática | Incluir diagramas, tabelas, capturas de tela |
| Duração | 3 dias |

### Task 5.3 — Redação do TCC (Resultados + Conclusão)

| Elemento | Detalhe |
|----------|---------|
| Fazer | Resultados dos testes, análise de segurança, lições aprendidas, conclusão |
| Prática | Dados objetivos: cobertura, vulnerabilidades, feedback de usuários |
| Duração | 2 dias |

### Task 5.4 — Diagramas e Figuras

| Elemento | Detalhe |
|----------|---------|
| Fazer | Diagramas de arquitetura, fluxo de segurança, resultados |
| Prática | Cada diagrama explicado em texto |
| Duração | 2 dias |

### Task 5.5 — Revisão e Formatação Final

| Elemento | Detalhe |
|----------|---------|
| Fazer | Formatação ABNT, referências, consistência do documento |
| Prática | Ler o documento completo do início ao fim sem pular nada |
| Duração | 2 dias |

### Task 5.6 — Apresentação Oral

| Elemento | Detalhe |
|----------|---------|
| Fazer | Slides: Problema → Solução → Resultados → Inovação |
| Prática | Apresentar para 2-3 pessoas antes da defesa |
| Duração | 1 dia |

### ✅ PONTO DE REVISÃO 5

1. Introdução: Alguém que não conhece entende o problema e solução?
2. Fundamentação: Conceitos aplicados ao projeto (não genéricos)?
3. Metodologia: Design e implementação documentados com diagramas?
4. Resultados: Dados objetivos sustentam as conclusões?
5. Conclusão: Lições aprendidas reais? Inovação clara?
6. Referências: Todas citadas? Formato ABNT correto?
7. Apresentação: Alguém que ouviu uma vez entende o projeto?

### 📌 Documentação Final
- TCC completo em formato ABNT
- Apresentação de slides
- Código fonte organizado
- Todos os relatórios de testes e segurança
- Portfólio do projeto (README, screenshots, demo)

---

## Checklist Diário de Trabalho

Antes de cada sessão:

- [ ] Qual task estou fazendo hoje?
- [ ] O que precisa ser entregue no final do dia?
- [ ] Alguém pode revisar o que fiz ontem?
- [ ] Documentei as decisões de hoje?
- [ ] Segurança foi considerada na task?
- [ ] UX foi considerado na task?
- [ ] Qualidade foi considerado na task?

---

## Princípios de Execução

1. **Não avance sem revisão**: Cada ponto de revisão é barreira obrigatória
2. **Prática > Teoria**: Cada task tem atividade prática — execute, não apenas leia
3. **Documentação é o processo**: Decisões do dia são registradas no dia
4. **Segurança desde o início**: Cada task tem ponto de segurança explícito
5. **UX é validado com pessoas reais**: Não basta gostar do design — usuários precisam testar
6. **Trabalhe de 3-5 em 3-5**: Cada task é curta para manter foco e motivação
7. **O equilíbrio é o objetivo**: Em cada decisão perguntar: seguro? Qualidade? Bom para o usuário?

---

> **Regra de ouro**: O TCC não é sobre terminar rápido — é sobre construir uma aplicação que equilibra segurança, qualidade e UX, e documentar o processo. Cada ponto de revisão existe para garantir que você está construindo algo do qual pode se orgulhar e defender na defesa oral.
