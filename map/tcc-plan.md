---
tags: [tcc, tasks, workflow, checkpoints, methodology]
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

# TCC — Engenharia Criptográfica: Tasks, Pontos de Revisão e Fluxo

> **Projeto**: Aplicação web para cliente final
> **Três pilares**: 🔒 Segurança · ✅ Qualidade · 🎨 UX
> **Filosofia**: Security by Design · Shift-Left · DevSecOps
>
> Este documento é o **mapa de execução**. Cada task tem um ponto de revisão onde você para, analisa, e decide se segue adiante ou ajusta o caminho.

---

## Como funciona o fluxo

Cada fase segue este ciclo:

```
📌 PONTO DE PARTIDA → 🔨 EXECUTA TASKS → ✅ PONTO DE REVISÃO → 🔄 AJUSTA → 🏁 PRÓXIMO PONTO
```

- **Ponto de Partida**: O que você precisa ter antes de começar
- **Tasks**: Trabalho prático (3-5 dias cada)
- **Ponto de Revisão**: Checklist de qualidade para validar se está no caminho
- **Ajuste**: Se algo falhou, volte ao ponto de partida e corrija antes de seguir

---

## FASE 0 — Preparação (antes do TCC começar)

**Objetivo**: Definir o que vai ser construído e por quê.

### Tasks

| # | Task | Como executar | Duração | Prática |
|---|------|--------------|---------|---------|
| 0.1 | Definir o problema: "Qual problema a app resolve para o cliente?" | Escrever 1 parágrafo sem usar jargão técnico | 1 dia | ✍️ Prática de escrita |
| 0.2 | Mapear os usuários: quem são, o que precisam, o que têm medo | Listar 3 perfis de usuários com medos e necessidades | 1 dia | 🧠 Análise de personas |
| 0.3 | Listar as funcionalidades mínimas (MVP) | Priorizar: o que é essencial vs. o que é "legal" | 1 dia | 📋 Priorização |
| 0.4 | Definir os 3 pilares do projeto | Escrever: o que segurança significa AQUI, qualidade AQUI, UX AQUI | 1 dia | 🎯 Definição de escopo |
| 0.5 | Escolher stack tecnológica | Justificar: por que esse framework/library/language | 1 dia | 🔍 Pesquisa comparativa |

### ✅ Ponto de Revisão 0

- [ ] O problema está claro o suficiente para explicar para alguém leigo?
- [ ] Os usuários foram pensados com seus medos e frustrações?
- [ ] O MVP tem menos de 5 funcionalidades?
- [ ] A stack escolhida faz sentido para a stack que você domina?
- [ ] Os 3 pilares estão definidos para ESTE projeto (não genéricos)?

### 📌 Documentação Gerada
- Documento de visão curto (1-2 páginas)
- Lista de personas
- Lista de funcionalidades priorizadas

---

## FASE 1 — Fundamentação Teórica

**Objetivo**: Construir a base intelectual para justificar TODAS as decisões técnicas do TCC.

### Task 1.1 — SDLC e o Ciclo de Vida do Software

| Elemento | Detalhe |
|----------|---------|
| **O que estudar** | As 6 fases do SDLC: Levantamento → Design → Implementação → Testes → Deploy → Manutenção |
| **Como aplicar** | Para cada fase, escrever como SE APLICA ao seu projeto específico |
| **Entregável** | Tabela: 6 fases do SDLC → como cada uma funciona no seu projeto |
| **Prática** | Mapear onde cada fase do SDLC entra no seu fluxo de trabalho real |
| **Duração** | 2 dias |

### Task 1.2 — Security by Design

| Elemento | Detalhe |
|----------|---------|
| **O que estudar** | Filosofia de projetar segurança desde o primeiro dia, não como "acréscimo" |
| **Como aplicar** | Para cada decisão de design do seu projeto, perguntar: "isso é seguro por design?" |
| **Entregável** | Texto: o que é, exemplos reais, por que é mais barato prevenir que corrigir |
| **Prática** | Pegar 3 decisões de design do seu projeto e analisar: "seguro por design ou segurança adicionada depois?" |
| **Duração** | 2 dias |

### Task 1.3 — DevSecOps

| Elemento | Detalhe |
|----------|---------|
| **O que estudar** | Evolução: DevOps → DevSecOps. Segurança como responsabilidade de todos, em todas as etapas |
| **Como aplicar** | Mapear quem faz o quê: desenvolvedor faz o quê? devops faz o quê? segurança faz o quê? |
| **Entregável** | Texto: o que é DevSecOps, diferença de DevOps, aplicação prática |
| **Prática** | Criar um diagrama mostrando onde a segurança entra em cada etapa do seu fluxo |
| **Duração** | 2 dias |

### Task 1.4 — Shift-Left

| Elemento | Detalhe |
|----------|---------|
| **O que estudar** | Mover verificações de segurança para o início do ciclo (design), não para o fim (produção) |
| **Como aplicar** | Onde no seu projeto você pode "shiftar" verificações para o início? |
| **Entregável** | Texto: conceito + diagrama: onde era antes vs. onde é agora |
| **Prática** | Para cada fase do SDLC no seu projeto, marcar: "verificação aqui?" ou "poderia ter verificado aqui?" |
| **Duração** | 2 dias |

### Task 1.5 — Criptografia Aplicada a Web

| Elemento | Detalhe |
|----------|---------|
| **O que estudar** | TLS/HTTPS, hashing (bcrypt), JWT, OAuth2, criptografia simétrica vs. assimétrica |
| **Como aplicar** | Para cada tipo de dado na sua app, definir: qual tipo de proteção usar? |
| **Entregável** | Tabela: tipo de dado → tipo de proteção → justificativa |
| **Prática** | Implementar login básico com bcrypt + JWT (mesmo que de teste) |
| **Duração** | 3 dias |

### Task 1.6 — UX e Segurança Juntas

| Elemento | Detalhe |
|----------|---------|
| **O que estudar** | Como implementar segurança sem tornar a interface frustrante |
| **Como aplicar** | Exemplos: login social (seguro + fácil), feedback visual em vez de alertas assustadores |
| **Entregável** | Texto: exemplos de segurança que NÃO pioram a UX |
| **Prática** | Listar 5 situações onde segurança e UX podem entrar em conflito no seu projeto e como resolver cada uma |
| **Duração** | 2 dias |

### Task 1.7 — Estado da Arte

| Elemento | Detalhe |
|----------|---------|
| **O que estudar** | 5-10 TCCs/projetos sobre segurança em web apps |
| **Como aplicar** | O que cada um fez de certo e de errado? O que seu projeto faz diferente? |
| **Entregável** | Tabela comparativa dos trabalhos relacionados |
| **Prática** | Escrever: "o que seu TCC faz que os outros não fazem?" (inovação do trabalho) |
| **Duração** | 3 dias |

### ✅ PONTO DE REVISÃO 1 — Fundamentação

**Pergunta-guia para parar e avaliar:**

1. **SDLC**: Consigo explicar cada fase do ciclo como se aplica ao MEU projeto?
2. **Security by Design**: Consigo apontar 3 decisões no meu projeto que seguem essa filosofia?
3. **DevSecOps**: Consigo desenhar quem faz o quê em cada etapa do fluxo?
4. **Shift-Left**: Consigo mostrar onde a segurança entrou no processo ANTES do código?
5. **Criptografia**: Consigo justificar por que uso hash em vez de encrypt para senhas?
6. **UX**: Consigo listar 3 tradeoffs entre segurança e UX e como resolveu cada um?
7. **Inovação**: Consigo responder: "o que torna meu projeto diferente dos outros?"

**Se qualquer resposta for "não"**: volte à task correspondente, refaça a pesquisa, e re-teste.

### 📌 Documentação Gerada
- Tabelas SDLC aplicadas ao projeto
- Textos fundamentais (A1-A6)
- Diagrama de fluxo de segurança
- Tabela de dados × proteção
- Estado da arte comparativo
- Definição da inovação do TCC

---

## FASE 2 — Design e Arquitetura

**Objetivo**: Projetar a aplicação inteira no papel antes de escrever uma linha de código.

### Task 2.1 — Modelagem de Dados

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Diagrama ER com todas as entidades, atributos, relações |
| **Como executar** | Identificar: o que o usuário precisa armazenar? Qual a relação entre dados? |
| **Ponto de segurança** | Que dados são sensíveis? Precisam de encrypt? Qual nível? |
| **Prática** | Desenhar no papel ou Penpot, depois codificar como migration |
| **Duração** | 3 dias |

### Task 2.2 — Arquitetura do Sistema

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Diagrama de camadas: frontend → backend → banco → segurança |
| **Como executar** | Cada camada tem uma responsabilidade. Definir fronteiras claras |
| **Ponto de segurança** | Onde ficam as validações? Onde ficam os secrets? Como o frontend se comunica com o backend? |
| **Prática** | Desenhar diagrama + escrever 1 parágrafo sobre cada camada |
| **Duração** | 3 dias |

### Task 2.3 — Protocolos de Segurança

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Definir: TLS, HSTS, CSP, CORS, rate limiting |
| **Como executar** | Para cada protocolo: o que faz, por que importa, como configurar |
| **Ponto de segurança** | Checklist de headers de segurança obrigatórios |
| **Prática** | Configurar o projeto com todos os headers desde o primeiro dia |
| **Duração** | 3 dias |

### Task 2.4 — Autenticação e Autorização

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Fluxo completo: login, registro, reset de senha, roles/permissions |
| **Como executar** | Desenhar o fluxo do usuário do ponto de vista UX E segurança |
| **Ponto de segurança** | Como senhas são guardadas? Como tokens são gerados? Quem pode acessar o quê? |
| **Prática** | Desenhar no papel cada fluxo + implementar o backend do login |
| **Duração** | 3 dias |

### Task 2.5 — Design de UX/UI

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Wireframes das telas principais: login, dashboard, perfil, configurações |
| **Como executar** | Focar em UX segura: cada tela deve ser clara sobre segurança sem ser assustadora |
| **Ponto de segurança** | Cada tela: onde a segurança é visível? É confortável para o usuário? |
| **Prática** | Testar wireframes com 2-3 pessoas: "o que você entenderia como seguro aqui?" |
| **Duração** | 3 dias |

### Task 2.6 — Plano de Criptografia

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Documento: onde usar hash vs encrypt vs JWT vs TLS |
| **Como executar** | Para cada tipo de dado na app, definir a proteção correta |
| **Ponto de segurança** | Onde ficam as chaves? Quem tem acesso? Como rotacionar? |
| **Prática** | Implementar 1 exemplo de cada tipo de proteção em código |
| **Duração** | 3 dias |

### Task 2.7 — Definição de APIs

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Listar todos os endpoints: método, URL, parâmetros, resposta esperada |
| **Como executar** | Cada endpoint tem validação de input definida |
| **Ponto de segurança** | Cada endpoint: qual role pode acessar? Quais inputs são validados? |
| **Prática** | Usar Swagger/OpenAPI para documentar os contratos |
| **Duração** | 2 dias |

### ✅ PONTO DE REVISÃO 2 — Design

**Pergunta-guia para parar e avaliar:**

1. **Modelagem**: O diagrama ER reflete tudo que o usuário precisa armazenar? Dados sensíveis estão protegidos?
2. **Arquitetura**: Cada camada tem fronteira clara? Segurança está em cada camada ou só no final?
3. **Protocolos**: Todos os headers de segurança estão listados? HTTPS é obrigatório?
4. **Autenticação**: O fluxo de login funciona? Senhas são hasheadas? Tokens têm validação?
5. **UX**: As telas são intuitivas? Segurança é visível sem ser assustadora?
6. **Criptografia**: Cada tipo de dado tem a proteção correta? Chaves estão seguras?
7. **APIs**: Todos os endpoints têm validação de input? Roles definidas?

**Se algo estiver vago ou contraditório**: volte à task e refaça ANTES de implementar.

### 📌 Documentação Gerada
- Diagrama ER
- Diagrama de arquitetura
- Checklist de protocolos de segurança
- Fluxos de autenticação (papel + código)
- Wireframes validados com usuários
- Plano de criptografia (documento)
- Contratos de API (Swagger/OpenAPI)

---

## FASE 3 — Implementação

**Objetivo**: Codificar a aplicação aplicando Security by Design e DevSecOps na prática.

### Fase 3A — Backend

### Task 3A.1 — Setup do Projeto

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Inicializar projeto, instalar dependências, configurar estrutura |
| **Como executar** | Framework escolhido na Fase 0, estrutura de pastas definida |
| **Ponto de qualidade** | Linter + formatter instalados desde o primeiro dia |
| **Ponto de segurança** | Headers de segurança configurados (T2.3), .env com secrets |
| **Prática** | Criar o projeto do zero, seguir a estrutura definida |
| **Duração** | 2 dias |

### Task 3A.2 — Banco de Dados + Migrations

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Criar schema do banco com migrations |
| **Como executar** | Seguir o diagrama ER da Fase 2 |
| **Ponto de segurança** | Dados sensíveis com encrypt? Colunas de senha não têm plaintext? |
| **Prática** | Executar migrations, verificar estrutura |
| **Duração** | 3 dias |

### Task 3A.3 — Sistema de Autenticação

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Login, registro, reset de senha com bcrypt + JWT |
| **Como executar** | Seguir o fluxo desenhado na Fase 2 |
| **Ponto de segurança** | Senhas são hasheadas? Tokens têm expiração? Refresh tokens implementados? |
| **Prática** | Testar login com senhas fracas e fortes, verificar comportamento |
| **Duração** | 4 dias |

### Task 3A.4 — Autorização e Roles

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Middleware de permissões: quem acessa o quê |
| **Como executar** | Definir roles (admin, usuário, etc.) + middleware que verifica role |
| **Ponto de segurança** | Rota protegida? Role verificada no middleware ou no controller? |
| **Prática** | Testar acesso com role errada (deve negar) |
| **Duração** | 3 dias |

### Task 3A.5 — APIs CRUD com Validação

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Implementar endpoints CRUD completos com validação de input |
| **Como executar** | Seguir os contratos definidos na Fase 2 |
| **Ponto de segurança** | Todo input validado? SQL injection prevenido? XSS prevenido? |
| **Prática** | Tentar injetar dados maliciosos nos endpoints — devem ser bloqueados |
| **Duração** | 3 dias |

### Task 3A.6 — Criptografia de Dados Sensíveis

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Dados pessoais encryptados em repouso (banco) |
| **Como executar** | Seguir o plano de criptografia da Fase 2 |
| **Ponto de segurança** | Chaves onde? Quem tem acesso? Dados em trânsito e em repouso? |
| **Prática** | Verificar que os dados no banco estão encrypt, não plaintext |
| **Duração** | 2 dias |

### ✅ PONTO DE REVISÃO 3A — Backend

**Pergunta-guia:**

1. **Setup**: Linter/formatter funcionando? Estrutura segue o planejado?
2. **Banco**: Schema corresponde ao diagrama ER? Dados sensíveis têm proteção?
3. **Autenticação**: Login funciona? Senhas são hasheadas? Tokens têm expiração?
4. **Autorização**: Acesso negado quando role errada? Middleware funciona?
5. **APIs**: Todo input validado? Tentativas de injection são bloqueadas?
6. **Criptografia**: Dados sensíveis no banco estão encrypt?

**⚠️ Se backend não passar em todos os checks**: corrigir ANTES de ir para frontend.

---

### Fase 3B — Frontend e UX

### Task 3B.1 — Setup Frontend

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Inicializar projeto frontend, configurar design system |
| **Como executar** | Framework escolhido na Fase 0, componentes base definidos |
| **Ponto de qualidade** | Componentes consistentes, tema definido |
| **Prática** | Criar o projeto do zero |
| **Duração** | 2 dias |

### Task 3B.2 — Telas de Autenticação

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Login, registro, reset de senha |
| **Como executar** | Seguir wireframes da Fase 2 |
| **Ponto de UX** | Feedback visual claro? Mensagens de erro são informativas não assustadoras? |
| **Ponto de segurança** | Validacao no frontend E no backend? Senhas não vão em plaintext? |
| **Prática** | Testar com pessoas reais: "o que o feedback significa?" |
| **Duração** | 3 dias |

### Task 3B.3 — Dashboard e Páginas Principais

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Interface funcional com navegação intuitiva |
| **Como executar** | Seguir wireframes da Fase 2 |
| **Ponto de UX** | Navegação é intuitiva? Usuário sabe onde está e para onde vai? |
| **Ponto de segurança** | Actions críticas (deletar, alterar permissões) têm confirmação? |
| **Prática** | Testar navegação com 2-3 pessoas sem instrução |
| **Duração** | 4 dias |

### Task 3B.4 — Feedback de Segurança

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Mensagens claras quando segurança é exigida (2FA, senha forte, sessão expirada) |
| **Como executar** | UX de segurança: não assustar, informar |
| **Ponto de UX** | O usuário entende POR que precisa fazer algo de segurança? |
| **Ponto de segurança** | Ação de segurança é obrigatória e não contornável? |
| **Prática** | Listar 5 momentos de segurança na app e escrever a mensagem para cada um |
| **Duração** | 2 dias |

### Task 3B.5 — Acessibilidade (a11y)

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Teclado funcional, leitor de tela, contraste adequado |
| **Como executar** | Testar navegação sem mouse, verificar contraste |
| **Ponto de qualidade** | App funciona para todos os usuários? |
| **Prática** | Navegar apenas com tab e enter, testar com leitor de tela |
| **Duração** | 2 dias |

### ✅ PONTO DE REVISÃO 3B — Frontend

**Pergunta-guia:**

1. **Setup**: Projeto funcional? Componentes consistentes?
2. **Autenticação**: Login funciona? Validação no frontend E backend?
3. **Dashboard**: Navegação intuitiva? Sem instrução, alguém consegue usar?
4. **Feedback de segurança**: Mensagens são claras e informativas?
5. **Acessibilidade**: Funciona sem mouse? Contraste adequado?

**⚠️ Se UX falhar (pessoas não entendem a interface)**: refazer wireframes antes de avançar.

---

### Fase 3C — Segurança Avançada

### Task 3C.1 — Validação de Input e Sanitização

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Proteção contra XSS, SQL Injection, CSRF |
| **Como executar** | Todo input validado, output sanitizado |
| **Ponto de segurança** | Tentar injetar scripts e dados maliciosos |
| **Prática** | Testar cada endpoint com payloads de ataque comuns |
| **Duração** | 2 dias |

### Task 3C.2 — Rate Limiting e Proteção contra Abuso

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Throttling de requisições, bloqueio de IP após tentativas, CAPTCHA |
| **Como executar** | Configurar middleware de rate limiting |
| **Ponto de segurança** | Login com senha errada muitas vezes é bloqueado? |
| **Prática** | Testar: tentar fazer 1000 requests por minuto — deve ser bloqueado |
| **Duração** | 2 dias |

### Task 3C.3 — Logging de Segurança e Auditoria

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Logs de ações sensíveis, tentativas de login falhas, mudanças de permissão |
| **Como executar** | Cada ação sensível gera log com timestamp, usuário, IP |
| **Ponto de segurança** | Logs são imutáveis? Quem pode acessar? |
| **Prática** | Verificar que logs existem para ações críticas |
| **Duração** | 2 dias |

### Task 3C.4 — HTTPS Obrigatório

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | TLS em toda a aplicação, HSTS, redirecionamento HTTP→HTTPS |
| **Como executar** | Configurar Caddy ou proxy reverso com TLS automático |
| **Ponto de segurança** | Todo tráfego é criptografado? Sem exceções? |
| **Prática** | Testar: `curl http://...` deve redirecionar para HTTPS |
| **Duração** | 1 dia |

### Task 3C.5 — Testes de Penetração Básicos

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Rodar OWASP ZAP, identificar vulnerabilidades, corrigir |
| **Como executar** | Scanner automático + revisão manual dos alerts |
| **Ponto de segurança** | Quantas vulnerabilidades foram encontradas? Todas corrigidas? |
| **Prática** | Documentar: vulnerabilidade encontrada → correção → re-teste |
| **Duração** | 3 dias |

### ✅ PONTO DE REVISÃO 3C — Segurança

**Pergunta-guia:**

1. **Validação**: Todos os inputs são validados? Payloads maliciosos são bloqueados?
2. **Rate limiting**: Acesso excessivo é bloqueado? Login com erros é limitado?
3. **Logging**: Ações sensíveis geram log? Logs são protegidos?
4. **HTTPS**: Todo tráfego é criptografado? Sem exceções?
5. **Pentest**: OWASP ZAP não encontra vulnerabilidades críticas?

**⚠️ Se vulnerabilidades críticas encontradas**: corrigir ANTES de ir para testes.

### 📌 Documentação Gerada
- Código funcional (backend + frontend)
- Log de decisões técnicas (por que essa ferramenta, esse padrão)
- Results do OWASP ZAP + correções
- Screenshots de testes funcionando
- Logs de segurança gerados

---

## FASE 4 — Testes e Qualidade

**Objetivo**: Validar que a aplicação é segura, funciona bem, e tem boa UX — antes de apresentar.

### Task 4.1 — Testes Unitários

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Testes unitários para backend e frontend |
| **Como executar** | Testar cada função/componente isoladamente |
| **Ponto de qualidade** | Cobertura de código > 80%? |
| **Prática** | Testar login com senha correta/incorreta, com usuário existente/não existente |
| **Duração** | 5 dias |

### Task 4.2 — Testes de Integração

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Testar fluxos completos: login → ação → logout |
| **Como executar** | Testar o sistema como um todo, não função por função |
| **Ponto de qualidade** | Fluxo inteiro funciona do início ao fim? |
| **Prática** | Simular o caminho de um usuário real do login ao logout |
| **Duração** | 3 dias |

### Task 4.3 — Testes de Segurança Automatizados

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | SAST (Semgrep), análise de dependências (Trivy) |
| **Como executar** | Rodar ferramentas de segurança no código e dependências |
| **Ponto de segurança** | Nenhuma vulnerabilidade crítica? Nenhum dependency com CVE? |
| **Prática** | Analisar cada alerta e decidir: ignorar (justificado) ou corrigir |
| **Duração** | 3 dias |

### Task 4.4 — Testes de Performance

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Testar sob carga: quantos usuários simultâneos? Tempo de resposta? |
| **Como executar** | Ferramenta de carga (k6, Artillery) |
| **Ponto de qualidade** | App não degrada com 50+ usuários simultâneos? |
| **Prática** | Testar com crescente número de usuários |
| **Duração** | 2 dias |

### Task 4.5 — Testes de UX (Usabilidade)

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Teste com usuários reais: "use o app sem instrução" |
| **Como executar** | Observar pessoas usando a app, anotar onde travam |
| **Ponto de UX** | Usuários conseguem fazer o que precisam sem ajuda? |
| **Prática** | Testar com 3-5 pessoas, documentar cada problema encontrado |
| **Duração** | 2 dias |

### Task 4.6 — Code Review e Refatoração

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Revisar todo o código, corrigir problemas encontrados |
| **Como executar** | Checklist de qualidade: nomes claros, funções pequenas, comentários onde necessário |
| **Ponto de qualidade** | Código legível? Funções pequenas? Sem duplicação? |
| **Prática** | Revisar cada arquivo, perguntar: "alguém que não conhece o projeto entende isso?" |
| **Duração** | 2 dias |

### Task 4.7 — CI/CD Pipeline

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Pipeline automático: push → testes → deploy |
| **Como executar** | Configurar GitHub Actions, GitLab CI ou similar |
| **Ponto de qualidade** | Toda mudança passa por testes automáticos? |
| **Prática** | Fazer um commit e verificar se o pipeline roda tudo sozinho |
| **Duração** | 1 dia |

### ✅ PONTO DE REVISÃO 4 — Qualidade

**Pergunta-guia:**

1. **Testes unitários**: Cobertura >80%? Testes passando?
2. **Testes de integração**: Fluxo inteiro funciona?
3. **Testes de segurança**: Nenhuma vulnerabilidade crítica? Dependencies atualizadas?
4. **Performance**: App não degrada com carga razoável?
5. **UX**: Usuários reais conseguem usar a app sem ajuda?
6. **Code review**: Código é legível? Sem duplicação? Funcções pequenas?
7. **CI/CD**: Todo push roda testes automaticamente?

**Se algo falhar**: corrigir antes da documentação final.

### 📌 Documentação Gerada
- Resultados de testes (screenshots, relatórios)
- Relatório de cobertura
- Resultados do SAST/Trivy + correções
- Relatório de usabilidade com usuários reais
- Configuração do CI/CD
- Lista de lições aprendidas durante os testes

---

## FASE 5 — Documentação e Apresentação

**Objetivo**: Transformar todo o trabalho em documento acadêmico e apresentação.

### Task 5.1 — Redação do TCC (Introdução + Fundamentação)

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Texto acadêmico: introdução do problema, revisão teórica (SDLC, Security by Design, DevSecOps, Shift-Left) |
| **Como executar** | Usar o material produzido na Fase 1, organizar em formato ABNT |
| **Prática** | Escrever para um leitor que NÃO conhece o tema |
| **Duração** | 3 dias |

### Task 5.2 — Redação do TCC (Metodologia + Implementação)

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Texto acadêmico: design, arquitetura, implementação, testes realizados |
| **Como executar** | Usar material das Fases 2, 3 e 4 |
| **Prática** | Incluir diagramas, tabelas e capturas de tela |
| **Duração** | 3 dias |

### Task 5.3 — Redação do TCC (Resultados + Conclusão)

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Resultados dos testes, análise de segurança, lições aprendidas, conclusão |
| **Como executar** | Dados objetivos: cobertura de testes, vulnerabilidades encontradas/corrigidas, feedback de usuários |
| **Prática** | Responder: "o que funcionou? O que não funcionou? O que aprendi?" |
| **Duração** | 2 dias |

### Task 5.4 — Diagramas e Figuras

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Diagramas de arquitetura, fluxo de segurança, resultados dos testes |
| **Como executar** | Usar Penpot, Mermaid, ou draw.io |
| **Prática** | Cada diagrama deve ser explicado em texto |
| **Duração** | 2 dias |

### Task 5.5 — Revisão e Formatação Final

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Formatação ABNT, revisão de referências, consistência do documento |
| **Como executar** | Verificar todas as referências citadas, formatação de títulos, sumário |
| **Prática** | Ler o documento completo do início ao fim sem pular nada |
| **Duração** | 2 dias |

### Task 5.6 — Apresentação Oral

| Elemento | Detalhe |
|----------|---------|
| **O que fazer** | Slides da defesa |
| **Como executar** | Problema → Solução → Resultados → Inovação |
| **Prática** | Apresentar para 2-3 pessoas antes da defesa oficial |
| **Duração** | 1 dia |

### ✅ PONTO DE REVISÃO 5 — Documentação

**Pergunta-guia:**

1. **Introdução**: Alguém que não conhece o projeto entende o problema e a solução?
2. **Fundamentação**: Os conceitos teóricos são aplicados ao projeto (não genéricos)?
3. **Metodologia**: O design e a implementação estão documentados com diagramas?
4. **Resultados**: Dados objetivos sustentam as conclusões?
5. **Conclusão**: Lições aprendidas são reais? Inovação do trabalho é clara?
6. **Referências**: Todas citadas? Formato ABNT correto?
7. **Apresentação**: Alguém que ouviu uma vez entende o projeto?

### 📌 Documentação Final Gerada
- TCC completo em formato ABNT
- Apresentação de slides
- Código fonte organizado
- Todos os relatórios de testes e segurança
- Portfólio do projeto (README, screenshots, demo)

---

## Resumo do Fluxo Completo

```
PREPARAÇÃO
  ├─ 0.1-0.5 → [REVISÃO 0] ✅
  │
FUNDAMENTAÇÃO
  ├─ 1.1-1.7 → [REVISÃO 1] ✅
  │
DESIGN E ARQUITETURA
  ├─ 2.1-2.7 → [REVISÃO 2] ✅
  │
IMPLEMENTAÇÃO
  ├─ 3A.1-3A.6 → [REVISÃO 3A - Backend] ✅
  ├─ 3B.1-3B.5 → [REVISÃO 3B - Frontend] ✅
  ├─ 3C.1-3C.5 → [REVISÃO 3C - Segurança] ✅
  │
TESTES E QUALIDADE
  ├─ 4.1-4.7 → [REVISÃO 4] ✅
  │
DOCUMENTAÇÃO E APRESENTAÇÃO
  ├─ 5.1-5.6 → [REVISÃO 5] ✅ → TCC ENTREGUE
```

---

## Princípios de Execução

1. **Não avance sem revisão**: Cada ponto de revisão é uma barreira obrigatória. Se não passar, volte e corrija.
2. **Prática > Teoria**: Cada task inclui uma atividade prática. Execute, não apenas leia.
3. **Documentação é o processo**: Decisões tomadas no dia são registradas naquele dia. Não deixe para depois.
4. **Segurança desde o início**: Cada task tem um ponto de segurança explícito. Se não tem, pergunte: "onde a segurança entra aqui?"
5. **UX é validado com pessoas reais**: Não basta gostar do seu design — usuários precisam testar.
6. **Trabalhe de 3-5 em 3-5**: Cada task é curta o suficiente para manter o foco e a motivação.
7. **O equilíbrio é o objetivo**: Em cada decisão, perguntar: isso é seguro? É de qualidade? É bom para o usuário?

---

## Checklist Diário de Trabalho (prática recomendada)

Antes de cada sessão de trabalho, verificar:

- [ ] Qual task estou fazendo hoje?
- [ ] O que precisa ser entregue no final do dia?
- [ ] Alguém pode revisar o que fiz ontem?
- [ ] Documentei as decisões de hoje?
- [ ] Segurança foi considerada na task de hoje?
- [ ] UX foi considerado na task de hoje?
- [ ] Qualidade foi considerada na task de hoje?

---

> **Regra de ouro**: O TCC não é sobre terminar rápido — é sobre construir uma aplicação que equilibra segurança, qualidade e UX, e documentar o processo. Cada ponto de revisão existe para garantir que você está construindo algo do qual pode se orgulhar e defender na defesa oral.
