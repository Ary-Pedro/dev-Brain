---
type: decision
parent: "[[work/projects/Acadêmico/TCC/TCC]]"
tags: [tcc, tese, escopo, convergencia]
scope: project
audience: human
source: human+ia
status: draft
confidence: medium
last_verified: 2026-09-18
---

# 00 — Tese e escopo (fonte da verdade do projeto)

> **Leia este arquivo primeiro.** Tudo mais no projeto é insumo dele. TCC em dupla: **Pedro Cézar** + **Pedro Vinicius**.

## 1. O que cada lado trouxe

| Quem | Pesquisa | Onde está | Status |
|---|---|---|---|
| **Pedro Vinicius** | Engenharia criptográfica aplicada à qualidade de software — modelo de 9 dimensões, validação com IA como agente desenvolvedor e adversarial, agilidade criptográfica, horizonte pós-quântico | `cc/TCC_Pedro_Ferreira_Engenharia_Criptografica.docx` (anteprojeto formal, orientador Prof. Alexandre Neves Louzada, cronograma jun–nov/2026) | entregue como Projeto Final I |
| **Pedro Vinicius** (anterior) | RSA × computação quântica, Shor, CRYSTALS-Kyber/Dilithium/SPHINCS+ | `cc/ATV7_Pedro_Ferreira_v5.docx` | **superado** pelo próprio autor — o texto declara o deslocamento de escopo |
| **Pedro Cézar** | **Evidência de teste lida por IA com visão computacional** — lacuna confirmada em 3 frentes, 34 ferramentas levantadas, 33/33 citações verificadas, 6 RQs com viabilidade | [[pesquisa-evidencia-teste-ia]] (`cc/Evidência de Teste com IA.html`) | levantamento de 20/08/2026 |
| **Pedro Cézar** | Releitura do trabalho de engenharia criptográfica → origem da direção **"TCC Arquitetura"** | `cc/*.docx` + notas | em curso |
| **Pedro Cézar** | U-SQUARE — extensão do SQUARE para integrar pilares no levantamento de requisitos | [[pesquisa-fundamentacao-teorica]] (`cc/notas.txt`) | levantamento |

## 2. Onde as duas pesquisas convergem (o ponto de junção)

Não são projetos concorrentes. Elas se encontram num único objeto:

> **A evidência de teste como artefato que precisa ser, ao mesmo tempo, íntegro (criptografia), conforme (norma) e legível por gente (IA + arquitetura).**

Cinco pontos de contato reais, não forçados:

1. **Objeto comum** — o trabalho de Vinicius trata de *engenharia criptográfica no ciclo de desenvolvimento*; o dossiê trata de *um artefato específico desse ciclo* (screenshot, vídeo, log). O segundo é o domínio de aplicação concreto do primeiro.
2. **Primitivas já mapeadas dos dois lados** — o dossiê já lista exatamente o que a evidência exige: SHA-2/SHA-3, HMAC, assinatura FIPS 186-5, timestamping RFC 3161, hash encadeado + Merkle para cadeia de custódia, AES-GCM, TLS 1.3. É a aplicação direta das dimensões *Seleção criptográfica*, *Gestão de chaves* e *Implementação* do modelo de 9 dimensões.
3. **Agilidade criptográfica = decisão de arquitetura** — a dimensão que Vinicius levantou (trocar algoritmo sem reconstruir o sistema) é, no pipeline de evidência, um requisito arquitetural concreto: separar domínio de provedor criptográfico. **É aqui que "TCC Arquitetura" ganha corpo.**
4. **IA com papel delimitado nos dois** — Vinicius: IA gera código, suíte externa julga (nunca a própria IA). Dossiê: IA lê evidência, mas o *problema do oráculo* (Barr et al., 2015) é tratado de frente. Mesma postura metodológica.
5. **Pós-quântica como horizonte, não implementação** — os dois chegam na mesma conclusão: o argumento *harvest now, decrypt later* justifica citar FIPS 203/204/205 em trabalhos futuros, sem obrigar a implementar.

## 3. ⚠️ A junção só funciona se ela ESTREITAR

O dossiê já avisa (seção 2): **cada pilar sozinho é um TCC inteiro; três com rigor equivalente não cabe em 6–9 meses.** Somar duas agendas de pesquisa piora isso, não melhora. A junção precisa ser um **corte**, não uma soma.

**Modo de falha a evitar**: LGPD citada de passagem, "AES-256" sem modelo de ameaça, LLM chamado de "agente" sem avaliação empírica — e a banca aponta, com razão, que nenhum pilar teve profundidade suficiente para caracterizar contribuição.

## 4. Formulação proposta (a decidir com o orientador)

> **Arquitetura de um pipeline que torna evidência de teste íntegra, conforme e legível: um agente de visão computacional que lê screenshot, vídeo e log já produzidos, sob requisitos de integridade criptográfica e conformidade normativa.**

Os 3 pilares, cada um com objeto mensurável — sem inventar métrica:

| Pilar | O que significa AQUI | Como se mede | Fonte |
|---|---|---|---|
| 🔒 **Segurança** | Integridade e cadeia de custódia da evidência + **PII em evidência visual** (a lacuna normativa de ouro: a ASVS exige mascarar dado sensível em log textual; ninguém diz o que fazer com um screenshot com CPF visível) | Modelo de ameaças do envio de evidência a LLM de terceiro; verificação de integridade (hash encadeado/Merkle); % de PII mascarada na imagem | [[pesquisa-evidencia-teste-ia]] §3 + 9 dimensões de Vinicius |
| 🏗️ **Arquitetura** | Como o requisito de segurança vira estrutura: separação domínio × provedor criptográfico × provedor de VLM; **agilidade criptográfica** (trocar primitiva ou modelo sem reconstruir); conformidade do relatório à **ISO/IEC/IEEE 29119-3** | Esforço de substituição de mecanismo; checklist de conteúdo exigido pela 29119-3 satisfeito pelo relatório gerado | 9 dimensões (Arquitetura, Agilidade) + dossiê §4 |
| 🎨 **UX** | O relatório gerado é **acionável por gente** — inclusive stakeholder não técnico | **Tempo de triagem de evidência** (com × sem o agente) → dimensão *Efficiency and Flow* do SPACE; **cobertura de evidência efetivamente revisada** (% de screenshots analisados sobre gerados) | dossiê §4 (métricas) + RQ1/RQ5 |

**Por que essa formulação resolve o risco de escopo:** os três pilares deixam de ser três pesquisas paralelas e viram **três critérios de avaliação do mesmo artefato**. Só existe uma contribuição (o pipeline), avaliada por três ângulos — que é exatamente o desenho do **Design Science Research**.

### Questão de pesquisa recomendada

Combina **RQ1** (viabilidade média-alta, coração da lacuna) com o recorte **B** de segurança (modelagem de ameaças, viabilidade alta) e o recorte **C** (29119-3 como critério objetivo, o mais seguro em banca):

> **QP1** — Como um agente multimodal transforma evidência de teste já executada em relatório estruturado e acionável, e qual a qualidade dessa transformação frente à inspeção manual?
> **QP2** — Que dados sensíveis são expostos ao processar evidência visual com um agente baseado em LLM, e que mitigações arquiteturais cabem?
> **QP3** — Os relatórios gerados satisfazem o conteúdo de documentação de teste exigido pela ISO/IEC/IEEE 29119-3?

Cada uma é respondida por um pilar, na ordem. O Manual do Orientando exige que o capítulo de Resultados responda cada QP explicitamente, uma por uma — com três, isso é executável.

### Metodologia

**Design Science Research** (Hevner et al., 2004; processo de Peffers et al., 2007) como espinha dorsal, porque entrega artefato e avalia utilidade. Dentro do ciclo DSR: mini-revisão sistemática (Kitchenham) alimentando a fundamentação + experimento controlado (Wohlin et al., 2012) comparando relatório tradicional (linha de base: Allure) × relatório com síntese gerada.

### Stack do protótipo (custo ≈ zero, tudo já verificado)
Playwright (gera trace/screenshot/vídeo) → VLM por API + modelo de pesos abertos como segunda perna (argumento anti-dependência de fornecedor) → Allure Report como linha de base de comparação. Atalho: Midscene.js (MIT) já resolve o encanamento screenshot→VLM.

## 5. O que fica FORA (decisão explícita, para defender em banca)

- **Implementar criptografia nova** — usa-se biblioteca madura. É aplicar segurança, não pesquisar criptografia (recorte A/B do dossiê).
- **Implementar pós-quântica** — entra como trabalhos futuros, com o argumento *harvest now, decrypt later*.
- **Propor o U-SQUARE como segunda contribuição** — vira *escolha metodológica* do levantamento de requisitos do pipeline, citada em uma seção de Metodologia. Propor um método novo **e** construir uma ferramenta = duas contribuições = o erro que o dossiê alerta.
- **Construir uma aplicação web completa com login/dashboard/roles** — o roadmap atual de [[tcc-plan]] descreve isso; **não é o objeto do TCC**. Ver seção 6.
- **Experimento de geração de código por IA com grupo controle/experimental** (do anteprojeto de Vinicius) — só entra se for o recorte dele na dupla; ver ponto em aberto.

## 6. ⚠️ Inconsistências do vault a resolver

1. **[[tcc-plan]] descreve outro projeto.** As 6 fases atuais (backend com bcrypt+JWT, dashboard, roles, a11y, pentest de app web) são o roteiro de *construir uma aplicação web genérica* — não de construir e avaliar um pipeline de leitura de evidência. O roadmap precisa ser reescrito sobre o ciclo DSR assim que a formulação for fechada. As subtasks `_tasks/*` têm o mesmo problema: são texto genérico, não decisões do projeto.
2. **Questões de pesquisa não existiam no vault** — agora propostas acima. O Manual do Orientando as exige numeradas na Metodologia e respondidas uma a uma nos Resultados.
3. **O dossiê estava fora do vault** — resolvido: [[pesquisa-evidencia-teste-ia]].

## 7. Pontos em aberto (decisão de vocês + orientador)

| # | Questão | Por que importa |
|---|---|---|
| 1 | **O TCC é um documento único em dupla, ou dois trabalhos com base de pesquisa compartilhada?** O anteprojeto formal está assinado só por Pedro Vinicius (mat. 1014668) | Define se a formulação da seção 4 substitui o anteprojeto ou convive com ele |
| 2 | Se for único: a mudança de objeto (de "modelo de engenharia criptográfica avaliado com IA" para "pipeline de evidência de teste") precisa de aval do orientador — **é mudança de escopo, não detalhe** | O anteprojeto já foi entregue com cronograma jun–nov/2026 |
| 3 | Se forem dois: qual recorte fica com quem? Sugestão natural — Vinicius mantém engenharia criptográfica/validação com IA; Pedro fica com arquitetura do pipeline de evidência | Evita os dois escreverem o mesmo capítulo |
| 4 | O pilar **UX** não aparece em nenhuma linha do anteprojeto formal (0 ocorrências de UX/usabilidade/experiência do usuário) | Se o anteprojeto é a base institucional, incluir UX é extensão a aprovar |
| 5 | Confirmar as pendências de fonte primária listadas em [[pesquisa-evidencia-teste-ia]] §10 antes da redação final | São os erros que custam caro em banca |
