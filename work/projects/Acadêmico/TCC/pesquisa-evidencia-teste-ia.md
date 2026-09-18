---
type: research
parent: "[[work/projects/Acadêmico/TCC/TCC]]"
tags: [tcc, dossie, evidencia-teste, visao-computacional, lacuna]
scope: project
audience: human
source: pedro-cezar
status: active
confidence: high
last_verified: 2026-08-20
---

# Dossiê — Evidência de Teste lida por IA (pesquisa Pedro Cézar)

> Levantamento de **20/08/2026**. Original: `Documents/cc/Evidência de Teste com IA.html` (o texto fica em `_files/_t.html`).
> **Ativo mais forte do projeto**: 33/33 citações verificadas em fonte primária, lacuna confirmada em 3 frentes independentes, 6 questões de pesquisa com viabilidade avaliada.

## 1. O achado central — a lacuna

> **Todas as ferramentas do mercado agem ANTES ou DURANTE a execução do teste. Nenhuma lê, com IA e visão computacional, a evidência que o teste já produziu.**

| Número | Significado |
|---|---|
| **34** | ferramentas levantadas, em 4 grupos |
| **0** | que leem evidência pós-execução com IA/CV |
| **33/33** | citações verificadas em fonte primária, zero divergências |
| **3** | lacunas de literatura confirmadas |

**Por grupo de ferramenta:**
- **A · Regressão visual** (Applitools, Percy, Chromatic, Playwright `toHaveScreenshot`, Argos, BackstopJS, Lost Pixel) → diff de pixel no instante da captura. Não lê depois.
- **B · Automação com IA** (mabl, Testim, Functionize, Katalon, testRigor, Tosca, Autify, Momentic, QA Wolf) → "IA" aqui é ML sobre seletor/DOM (auto-healing) ou LLM sobre texto. Quase nada de visão real.
- **C · Agentes de navegador** (Skyvern, Midscene.js, browser-use, Stagehand, Computer Use, ChatGPT agent, Agent-E) → VLM de verdade, mas para **decidir a próxima ação**, não para relatar.
- **D · Gestão de evidência** (Allure, ReportPortal, Currents, Testomat, Xray, Zephyr, Datadog CI) → **armazenam e não interpretam**. São bancos de anexos.

**Caso mais próximo**: Auto-Analyzer do ReportPortal agrupa falhas por causa raiz — mas só sobre **texto** (stack trace, log). Ninguém estendeu ao conteúdo visual. **Vídeo de execução é o ponto cego mais evidente**: várias ferramentas guardam, nenhuma analisa.

### As 3 lacunas de literatura confirmadas

1. **PII em evidência visual de teste** — nem OWASP ASVS, nem ISO/IEC 27002, nem LGPD tratam screenshot/vídeo de teste como vetor de vazamento de dado pessoal. Tratam log textual com riqueza de detalhe e param ali. Nenhum artigo revisado por pares nesse recorte.
2. **RAG e sumarização sobre evidência de teste** — não existe pipeline padronizado "evidência → informação acionável". Os mais próximos resolvem sub-tarefas: AXNav (CHI 2024) faz replay de teste de acessibilidade em vídeo capitulado; Owl Eyes → Nighthawk localiza bug visual. Nenhum agrega screenshot + vídeo + log + relatório numa narrativa fim-a-fim.
3. **Benchmark de bug visual** — não há equivalente ao SWE-bench. O mais próximo é o dataset do Owl Eyes (21.980 screenshots rotulados), mas é dataset de artigo, não benchmark mantido.

## 2. ⚠️ Risco de escopo — ler antes de fechar o tema

> **Cada um dos três pilares é, sozinho, um TCC inteiro. Amarrar os três com rigor equivalente não cabe em 6–9 meses.**

**Modo de falha típico em banca**: LGPD citada de passagem, "AES-256" usado sem modelo de ameaça nem justificativa, o LLM chamado de "agente" sem avaliação empírica séria → a banca aponta, com razão, que nenhum pilar foi tratado com profundidade suficiente para caracterizar contribuição.

### Os 3 recortes que preservam os pilares sem inviabilizar o trabalho

| Recorte | Como Segurança entra | Onde fica a contribuição | Viabilidade |
|---|---|---|---|
| **A · Segurança como requisito não-funcional** | Primitivas estabelecidas (bibliotecas maduras, nada de esquema novo) só para proteger evidência em trânsito e repouso. **Aplicar** segurança, não pesquisar criptografia. | No pipeline de IA/CV; normas como referencial de avaliação (subconjunto da ISO/IEC 25010) | **alta** |
| **B · Segurança como modelagem de ameaças** | Um capítulo de análise de risco substitui a implementação: que dado sensível vaza ao enviar screenshot/log para API de LLM de terceiro, e que mitigação cabe (redação automática, modelo local, cifra em repouso) | No pipeline, com o pilar de qualidade avaliando o relatório gerado | **alta** |
| **C · Conformidade normativa como critério objetivo** | Vira parágrafo de trabalhos futuros — honesto e defensável | Os relatórios gerados satisfazem o conteúdo exigido pela ISO/IEC/IEEE **29119-3**? Critério objetivo, citável, verificável | **alta** |

A e B são os mais próximos da formulação original (mantêm segurança como pilar de verdade sem exigir profundidade de criptografia aplicada). **C é o mais seguro em banca**, porque troca "achei que ficou bom" por critério normativo.

## 3. Pilar A — Segurança e criptografia

> O gancho não é criptografia em si — é a **lacuna normativa**: as normas sabem proteger log textual e não sabem o que fazer com evidência visual.

### Normas, com a cláusula que interessa

| Norma | Versão | Cláusula que conecta à evidência de teste |
|---|---|---|
| ISO/IEC 27001 · 27002 | 2022 ✅ | 27002 **5.33** Protection of records · **8.15** Logging · **8.24** Use of cryptography ⚠️ redação literal de 8.15/8.24 não confirmada em fonte aberta |
| NIST CSF 2.0 | fev/2024 ✅ | **RS.AN** exige que "incident data and metadata are collected, and their integrity and provenance are preserved" — é o problema descrito em linguagem de framework. **Abrir o capítulo teórico por aqui.** |
| NIST SP 800-53 Rev.5 | rel. 5.2.0, ago/2025 | **AU-9** Protection of Audit Information · **AU-10** Non-repudiation ("irrefutable evidence") · **SC-13** Cryptographic Protection · **SI-7** Integrity verification tools |
| NIST SP 800-218 (SSDF) + 800-218A | v1.1 fev/2022 · 218A jul/2024 | **218A é o perfil do SSDF para IA generativa** — prova oficial e recente de que órgãos normativos reconhecem que incorporar IA no ciclo pede práticas próprias. **Ponte formal entre os dois pilares.** |
| OWASP Top 10 | 2025 ⚠️ | Edição existe e está final, mas a lista A01–A10 não pôde ser extraída (páginas são stubs client-side). **Conferir no navegador antes de citar.** |
| OWASP ASVS | 5.0.0, 30/05/2025 ✅ | Capítulos de logging/erro, criptografia (inventário de chaves via SP 800-57, AES-GCM, proibição de MD5/ECB), proteção de dados. ⚠️ Confirmar se o prefixo "V" persiste nos identificadores da 5.0.0 |

### Criptografia aplicada ao objeto (evidência de teste)

| Finalidade | Primitiva e norma |
|---|---|
| Integridade da evidência | SHA-2 (FIPS 180-4) · SHA-3/SHAKE (FIPS 202) · HMAC (FIPS 198-1) |
| Não-repúdio | Assinatura digital (FIPS 186-5, fev/2023) |
| Prova de existência no tempo | **Timestamping RFC 3161** — TSA atesta que aquele hash de screenshot existia antes de um instante |
| Cadeia de custódia | **Hash encadeado + árvore de Merkle** (prova de inclusão) + ancoragem periódica → qualquer reescrita da história é detectável |
| Confidencialidade | AES-GCM (SP 800-38D) em repouso · TLS 1.3 (RFC 8446) em trânsito · chaves conforme SP 800-57 |
| Horizonte pós-quântico | FIPS 203 ML-KEM · FIPS 204 ML-DSA · FIPS 205 SLH-DSA (publicados 13/08/2024) ✅ |

Argumento para citar pós-quântica em 2026: **harvest now, decrypt later** — evidência assinada hoje com RSA/ECDSA, para valer em auditoria de longo prazo, pode ser comprometida retroativamente. Rende seção de trabalhos futuros atual, **sem exigir implementação**.

### LGPD — artigos conferidos no texto do Planalto

- **Art. 12** — define dado anonimizado ("meios técnicos razoáveis e disponíveis na ocasião")
- **Art. 13, §4º** — define pseudonimização
- **Art. 6º, III** — princípio da necessidade ("limitação do tratamento ao mínimo necessário") → âncora para defender dado sintético/mascarado em vez de cópia de produção
- **Art. 6º, VIII** — princípio da prevenção
- **Art. 46** — obriga medidas técnicas e administrativas de segurança → âncora legal para exigir controles sobre artefatos de teste
- **Art. 7º e Art. 11, II, "c"** — tratamento para pesquisa, "garantida, sempre que possível, a anonimização"

### 🏆 Gancho de ouro (contribuição original)

> A ASVS exige, **para log textual**, que dado sensível seja mascarado ou hasheado. Um **screenshot** de tela de teste com nome e CPF reais visíveis é, tecnicamente, dado pessoal não anonimizado — **e nenhuma norma diz o que fazer com ele**.

Enquadrar como **lacuna normativa identificada**, e a ferramenta do TCC passa a ser a **resposta técnica a ela**: um agente de visão computacional que aplica sobre imagem o mesmo princípio de mascaramento que a norma já exige para texto. Isso justifica a existência do artefato em vez de apenas descrevê-lo.

## 4. Pilar B — Engenharia, padrões e qualidade

| Norma | Situação | Por que importa |
|---|---|---|
| **ISO/IEC 25010** | 2023, ed.2 ⚠️ | Edição vigente tem **nove** características (confirmado no texto: "composed of nine characteristics"), contra oito na de 2011. ⚠️ **Os nomes das nove NÃO foram confirmados.** Circula em blog que "Safety" entrou e "Usability" virou "Interaction Capability" — não verificado. Conferir na norma/ABNT antes de citar subcaracterística. |
| **ISO/IEC 25012** | 2008, reafirmada jan/2025 ✅ | **Qualidade de DADOS**, 15 características em 2 perspectivas. **É a norma que fala do objeto real**: screenshot, log e relatório são dados, com acurácia, completude, atualidade e credibilidade próprias. ⚠️ 15 nomes só aparecem como imagem — conferir. |
| **ISO/IEC 25024** | 2015 | Par natural da 25012: define **como medir** cada característica de qualidade de dados → métrica rastreável a norma em vez de métrica inventada |
| ISO/IEC 25000 | 2014 | Guia da família SQuaRE |

### Normas de teste e ciclo de vida

- **ISO/IEC/IEEE 29119-3** (2021, ed.2) — **Documentação de teste. Substituiu a IEEE 829-2008. É a norma que define que evidência deve existir.**
- 29119-1 (2022, conceitos) · 29119-2 (2021, processos) · 29119-4 (2021, técnicas) · TR 29119-6 (2021, ágil) · ⚠️ 29119-5 (2016?, não confirmada)
- **ISO/IEC/IEEE 12207** (2026, ed.2) ✅ — publicada em **29/04/2026**, substitui a de 2017. Norma atualizada há poucos meses, vale destacar.
- ISO/IEC/IEEE 15288 (2023, ed.2) · IEEE 1012 (2024) ✅ V&V

### 🏆 Gancho de ouro (amarração)

> A **29119-3** define **o que deve existir** como evidência (plano, caso, log, relatório de anomalia). Ela **não resolve** o problema de tornar essa massa documental navegável e interpretável por gente. É exatamente aí que a ferramenta entra — e é o enquadramento que transforma "fiz um projeto com IA" em "resolvi um problema que a norma deixa aberto".

### Maturidade de processo
- **CMMI V3.0** (abr/2023, ISACA) — 5 níveis, Practice Areas desde V2.0
- **MPS.BR** ✅ — Guia Geral MPS de Software:2024, 7 níveis (G→A). **Diferencial nacional real**: nenhuma ferramenta comercial cita MPS.BR e a banca brasileira reconhece. ⚠️ MPS-TST não localizado como vigente — não citar sem conferir.
- TMMi — Framework Model v2.0, 5 níveis ⚠️ ano do v2.0 não confirmado

### Métricas para avaliar se a ferramenta funcionou

⚠️ **DORA tem CINCO métricas, não quatro** (verificado em dora.dev): deployment frequency · change lead time · change fail rate · **failed deployment recovery time** (substituiu o MTTR) · **deployment rework rate**. Citar "as quatro métricas DORA" em 2026 é erro fácil de a banca pegar.

Métricas que fazem sentido aqui:
- **Tempo de triagem de evidência** — quanto tempo um QA leva para entender um relatório com e sem o agente → mapeia para *Efficiency and Flow* do SPACE
- **Failed deployment recovery time** (DORA) — a fluidez dada aos dados acelera a causa raiz?
- **Cobertura de evidência efetivamente revisada** — % de screenshots analisados sobre gerados. Ataca de frente o problema da evidência que ninguém lê.
- **Precisão e recall** na distinção falha real × teste instável → liga à literatura de flaky tests
- **Defect escape rate** e densidade de defeitos, antes e depois

Referências: dívida técnica → Kruchten, Nord e Ozkaya (IEEE Software, 2012). Produtividade → Forsgren et al., *The SPACE of Developer Productivity* (ACM Queue, 2021), 5 dimensões.

## 5. Ator — IA, agentes e visão computacional

**Ponto de partida obrigatório:**
- **Wang et al.**, *Software Testing with Large Language Models: Survey, Landscape, and Vision* — arXiv:2307.07221, IEEE TSE. 102 estudos. **Ler antes de qualquer outra coisa.**
- **Hou et al.**, *LLMs for Software Engineering: A Systematic Literature Review* — ACM TOSEM 2024, 10.1145/3695988. 395 artigos.

**Linha mais próxima (detecção visual de defeito de UI):**
- **Owl Eyes** (ASE 2020) — 21.980 imagens rotuladas, validado em 2.200 apps, 56 problemas achados, 25 confirmados/corrigidos
- **Nighthawk** (IEEE TSE) — sucessor, faz localização automática
- **Huang et al.** (IEEE TSE 2026) — bugs de exibição por configuração no Android. Prova que a linha segue ativa.
- **AXNav** (CHI 2024) — **o irmão acadêmico mais direto da proposta**: agente com LLM+visão executa teste de acessibilidade a partir de linguagem natural e devolve vídeo navegável em capítulos. **Ler com atenção — é quem mais chegou perto.**
- **Seenomaly** (ICSE 2020) — linting visual de animação de UI

**Agentes GUI baseados em VLM**: UI-TARS (2501.12326) · OmniParser (2408.00203) · SeeClick (2401.10935) · CogAgent (2312.08914) · ShowUI (2411.17465) · Aguvis (2412.04454) · Ferret-UI (2404.05719 ⚠️ veículo não confirmado)

⚠️ **Benchmarks — não citar os números como estado da arte atual**: OSWorld (humano 72,36% · melhor agente 12,24%), ScreenSpot-Pro (18,9%), WebArena (GPT-4 14,41% · humano 78,24%), AndroidWorld (30,6%), SWE-bench (Claude 2: 1,96%). São valores de **lançamento (2023–2025)**. O estado da arte de 2026 é sensivelmente mais alto, mas nenhum número de 2026 foi confirmado. **Checar os leaderboards oficiais antes da redação final** — citar número de lançamento como atual é erro que membro de banca da área percebe na hora.

### Limitações e riscos — a seção que salva o trabalho na banca
- **Problema do oráculo** — Barr, Harman, McMinn, Shahbaz e Yoo (IEEE TSE, 2015). Um LLM decidindo se um screenshot está correto **é um problema de oráculo**, não conveniência de engenharia. Tratar de frente.
- **Não-determinismo** — Sawadogo et al. (SANER 2025) medem quanto a mesma entrada gera saídas diferentes. Teste exige reprodutibilidade → conflito de fundo. Mitigações: temperatura zero, múltiplas amostragens com votação, oráculo híbrido humano-IA.
- **Flakiness de UI** — Romano et al. (ICSE 2021): teste de UI é a categoria mais propensa a instabilidade. Base histórica: Luo et al. (FSE 2014).
- **Alucinação** — Ji et al. (ACM CSUR, 2023); Huang et al. (ACM TOIS, 2025).
- **Custo de inferência** — não existe paper citável revisado por pares. Tratar qualitativamente (nº de chamadas × tokens de imagem × preço tabelado) e **declarar que é estimativa própria**.

## 6. Questões de pesquisa candidatas (com viabilidade)

| RQ | Formulação | Viabilidade |
|---|---|---|
| **RQ1** | Como um agente multimodal pode transformar evidências de teste já executadas (screenshots, vídeos, logs) em **relatórios estruturados e acionáveis**, e qual a qualidade dessa transformação frente à inspeção manual? | **média-alta** — é o coração da lacuna |
| **RQ2** | Um agente com visão computacional detecta falhas visuais de UI (regressão de layout, elemento quebrado) com acurácia comparável a testadores humanos? | **alta** — experimento delimitado, injeção de defeitos conhecidos, precisão/recall |
| **RQ5** | Comparando modelos multimodais na tarefa de sumarizar evidências para **stakeholders não técnicos**, qual o desempenho em acurácia, custo e tempo? | **alta** — menor risco de execução, menor originalidade conceitual |
| **RQ4** | Quais características da ISO/IEC 25010 devem orientar o projeto de um pipeline de IA para relatórios de teste, e como avaliar conformidade? | **média** — viável se restrita a 2-3 características |
| **RQ3** | Como estruturar a proteção de dados sensíveis em evidências processadas por agente LLM, à luz da LGPD e ISO/IEC 27001? | **baixa-média** — baixa se implementação cripto completa; **média se só modelagem de ameaças** (= recorte B) |
| **RQ6** | Pipeline único que proteja criptograficamente + garanta conformidade + analise com IA/CV? | **baixa** — é a formulação original inteira. **Agenda de mestrado, não TCC de graduação.** |

**As duas que o dossiê defenderia: RQ1 e RQ2.**

## 7. Metodologia recomendada

| Método | Quando usar | Referência canônica |
|---|---|---|
| **Design Science Research** | **Espinha dorsal** — entrega artefato e avalia utilidade. Método mais natural para o tema. | Hevner, March, Park e Ram (2004), MIS Quarterly 28(1), 75–105. Processo: Peffers et al. (2007), JMIS 24(3), 45–77 |
| Revisão sistemática | Consolidar a fundamentação, com protocolo e strings de busca | Kitchenham (2004) TR/SE-0401; Kitchenham e Charters (2007) EBSE-2007-01 |
| Experimento controlado | Comparar o agente contra linha de base humana/heurística → serve RQ2 e RQ5 | Wohlin et al. (2012), *Experimentation in Software Engineering*, Springer |
| Estudo de caso | Avaliar em pipeline CI/CD real de empresa | Runeson e Höst (2009), EMSE 14(2); Yin (2018) |
| Prova de conceito com avaliação | **Formato mais viável em graduação** — é a etapa *demonstration and evaluation* do DSR | Hevner/Peffers; Easterbrook et al. (2008) |

**Recomendação do dossiê**: DSR como espinha dorsal + mini-revisão sistemática (Kitchenham) alimentando a fundamentação + experimento controlado ou estudo de caso como avaliação dentro do ciclo DSR.

## 8. Trabalhos correlatos — os vizinhos mais próximos

- **Fagundes e Teixeira (UFPE)**, *Evaluating LLMs for Multimodal GUI Test Generation in Android Applications* — SAST 2025, DOI 10.5753/sast.2025.13852 ✅. Usa LLM multimodal para **gerar** teste a partir da tela. **Você quer o inverso**: ler a evidência que o teste já produziu.
- **Marques et al. (Sidia)**, *Validation of Image Content Using LLMs and RAGs* — SAST 2025, DOI 10.5753/sast.2025.13970 ✅. Valida conteúdo de imagem com LLM+RAG, mas é resumo industrial de 2 páginas.
- **Nogueira, H.M. (UFMG, 2025)** — dissertação *An empirical study on the availability and usage of fake data*, orient. André Hora ✅. Único trabalho BR que toca dado sintético + privacidade em teste. Não trata de visão computacional.
- **Qassem (2025)**, *A Survey on Visual GUI Testing for Automatic Test Generation* (SEKE) — mapeamento mais recente e próximo. **Ler primeiro para não redescobrir a roda.**
- Linha **Alegroth e Borjesson** (ICST 2012–2018) — Visual GUI Testing industrial pré-LLM, template matching. Marco histórico do capítulo.

⚠️ **Inversão fácil de confundir**: "QA de software baseado em LLM" é o problema **oposto**. Deixar explícito no texto: *usa LLM para fazer QA*, não *avalia a qualidade de sistemas que usam LLM*.

### Onde virar artigo
- **SAST** (Simpósio Brasileiro de Testes de Software) — venue mais alinhado. X edição set/2025, Recife: 15 artigos completos de 34 submissões.
- **SBQS** — tem **Concurso de TCC** e trilha de IC. Vitrine estudantil mais direta.
- **ISE** (Workshop de Engenharia de Software Inteligente, satélite CBSoft) — foco em LLM/IA aplicados a ES
- **SBES** · **SBSeg** (buscas por teste × LGPD × dado sintético não retornaram nada na interseção segurança × teste — é lacuna e oportunidade)

⚠️ Chamadas de 2026/2027 não verificadas (sites JS, DNS não resolvia em 20/08/2026). ⚠️ WTDSoft não localizado na lista atual de satélites do CBSoft.

## 9. Stack sugerida para o protótipo (custo ≈ zero)

1. **Gerar a evidência** — Playwright (Apache-2.0): trace, screenshot e vídeo nativos com `--trace on --video on`. Padrão de fato, evita reinventar a captura.
2. **Ler a evidência** — *o núcleo da contribuição*. VLM por API para prototipar rápido + modelo de pesos abertos (Qwen-VL, GLM-4V) como segunda perna → permite argumentar em banca que não há dependência de fornecedor único.
3. **Apresentar o resultado** — Allure Report (Apache-2.0, self-hosted) como **linha de base**: compara "relatório tradicional" vs. "relatório com síntese gerada". **Isso vira o experimento.**

**Atalho de arquitetura**: Midscene.js (MIT) já resolve o encanamento screenshot→VLM. Foi feito para **agir**; adaptá-lo para **descrever o que vê** é exatamente o recorte.

### Achados de mercado úteis
- **Lost Pixel arquivado em 22/04/2026** ✅ — "joining Figma". Alternativa open source saiu do mapa; mencionar como consolidação do setor.
- **Operator virou ChatGPT agent** — não citar "Operator" como produto vigente.
- **Skyvern é AGPL-3.0** — copyleft forte, restritivo para uso comercial embutido. Dado relevante se discutir adoção.
- **MCP do Currents.dev** dá acesso a dados históricos para agentes externos → o mercado **reconhece a demanda** de "uma IA lendo meus dados de teste", mas **terceiriza a leitura**. Evidência mais concreta de que a lacuna é percebida e não preenchida.

## 10. Pendências do dossiê — RESOLVIDAS (busca de 18/09/2026)

Todos os itens que o levantamento de agosto deixou em aberto foram confirmados. Substituem o que estava marcado como pendente.

### ISO/IEC 25010:2023 — as nove características ✅

**Functional suitability · Performance efficiency · Compatibility · Interaction capability · Reliability · Security · Maintainability · Flexibility · Safety**

Mudanças em relação à edição de 2011, confirmadas: *Usability* foi substituída por **Interaction capability**; *Portability* por **Flexibility**; **Safety** foi acrescentada (subcaracterísticas: operational constraint, risk identification, fail safe, hazard warning, safe integration). Novas subcaracterísticas: *inclusivity* e *self-descriptiveness* (interaction capability), *resistance* (security), *scalability* (flexibility). *User interface aesthetics* virou **user engagement**; *maturity* virou **faultlessness**.

⚠️ A edição de 2023 revisa **apenas o modelo de qualidade de produto**. As demais partes migraram para **ISO/IEC 25002** (visão geral e uso dos modelos) e **ISO/IEC 25019** (qualidade em uso). Citar a 25010 como se ainda contivesse o modelo de qualidade em uso é erro.

### ISO/IEC 25012 — as quinze características ✅

| Perspectiva | Características |
|---|---|
| **Inerente** (5) | accuracy · completeness · consistency · credibility · currentness |
| **Inerente e dependente do sistema** (7) | accessibility · compliance · confidentiality · efficiency · precision · traceability · understandability |
| **Dependente do sistema** (3) | availability · portability · recoverability |

Aplicação direta ao objeto: uma captura de tela tem *accuracy* (representa o estado real da interface?), *currentness* (corresponde à versão testada?), *credibility* (é autêntica e não adulterada?), *traceability* (liga-se ao caso de teste?) e *confidentiality* (contém dado pessoal?).

### OWASP Top 10:2025 — lista final ✅

A01 Broken Access Control · A02 Security Misconfiguration · A03 **Software Supply Chain Failures** (nova) · A04 Cryptographic Failures · A05 Injection · A06 Insecure Design · A07 Authentication Failures · A08 Software or Data Integrity Failures · A09 **Security Logging and Alerting Failures** · A10 **Mishandling of Exceptional Conditions** (nova)

Relevante para o trabalho: **A09** trata diretamente de falhas de registro e alerta — é a categoria sob a qual a evidência de teste mal protegida se enquadra. SSRF foi absorvida pela A01; Security Misconfiguration subiu de 5º para 2º; Cryptographic Failures caiu de 2º para 4º (atribuído à melhora na adoção de TLS e em conjuntos de cifras padrão).

### OWASP ASVS 5.0.0 — numeração ✅

Formato do identificador: `<capítulo>.<seção>.<requisito>` — ex. `1.2.5`. **Não há prefixo "V" no identificador do requisito**; o "V" aparece apenas no rótulo do capítulo (V1 … V17). Forma versionada recomendada para citação externa: `v5.0.0-1.2.5` (o `v` sempre minúsculo). **345 requisitos em 17 capítulos** (70 no L1, 183 no L2, 92 no L3).

Capítulos relevantes ao trabalho: **V11 Cryptography** · **V12 Secure Communication** · **V13 Configuration** · **V14 Data Protection** · **V16 Security Logging and Error Handling**. Reestruturação substancial em relação à 4.0.x — mapeamento necessário ao migrar avaliação.

### Demais confirmações ✅

| Item | Confirmado |
|---|---|
| **ISO/IEC/IEEE 29119-5** | **2024, edição 2** (dez/2024), catálogo ISO 87233, substitui a de 2016. Keyword-driven testing |
| **Delamaro, Maldonado e Jino** | 2. ed. Rio de Janeiro: **Elsevier**, 2016 (ISBN 978-85-352-8352-5). 1ª ed. Campus, 2007. Campus e Elsevier são o mesmo selo — explica a variação nas referências |
| **Modelo brasileiro de maturidade de teste** | O nome correto é **MPT.Br** (Melhoria do Processo de Teste Brasileiro), não "MPS-TST". Criado por ALATS em parceria com a RioSoft, **cinco níveis**, compatível com MPS.BR e CMMI, baseado em MMT, CMMI e TSM, documentação conforme IEEE-829. Nível 5 = *Automação e Otimização*. Publicado nos anais estendidos do CBSoft |
| **MPS.BR** | Guia Geral MPS de Software:2024, sete níveis (G→A). Atualmente compatível com **CMMI-DEV V3.0** e usa método de avaliação **ISO 33000** |
| **Workshop de teses do SBQS** | Chama-se **WTDQS** (não WTDSoft) |

### Leaderboards — números de setembro de 2026 ✅

| Benchmark | Estado da arte (set/2026) | Observação |
|---|---|---|
| **ScreenSpot-Pro** | **87,9%** (Claude Opus 4.8); GPT-5.4 85,4%; Qwen3.8 Max 84,5% | Era 18,9% no lançamento. Mede *grounding*, não conclusão de tarefa ponta a ponta |
| **OSWorld** | 78,8% (Seed 2.1 Pro) no board llm-stats; 63,5% (Agent S3 w/ bBoN) no cenário clássico de 369 tarefas | Era 12,24% no lançamento (humano 72,36%). **OSWorld 2.0 é conjunto separado e mais difícil** (108 fluxos longos, ~1,6h de mediana humana) — não comparar com os números de 369 tarefas |

⚠️ **Consequência para o texto**: a afirmação "agentes multimodais ainda estão muito abaixo do humano" **não é mais verdadeira** em *grounding* de interface. Reformular a justificativa de viabilidade técnica: o argumento agora é que a capacidade existe e está madura — o que falta é aplicá-la à leitura de evidência, não à ação.

### Literatura brasileira — busca refeita ✅

A BDTD não indexa nenhum trabalho na interseção exata (visão computacional + evidência de teste). Dois trabalhos adjacentes localizados:
- **Silva, K. R. S.** (USP/ICMC, 2026) — dissertação de mestrado, *Uma investigação sobre o uso de LLM na geração de testes: estudo de caso entre linguagens de programação e ChatGPT*, 90 p. Prompts orientados a cobertura elevaram a taxa em **32,5%**. Trata de **geração**, não de leitura de evidência.
- **UFC** (TCC, 2025) — *Avaliação da qualidade de testes em Python gerados por LLMs*: Copilot, Amazon Q Developer e LLaMa, com ênfase em *test smells*.

**A lacuna se mantém na literatura brasileira.**

## 11. Enriquecimento de setembro de 2026

### Novo trabalho correlato — o mais próximo em raciocínio, não em modalidade

**Riddell et al.**, *Stalled, Biased, and Confused: Uncovering Reasoning Failures in LLMs for Cloud-Based Root Cause Analysis* — **FORGE '26** (IEEE/ACM Third International Conference on AI Foundation Models and Software Engineering), abr/2026, Rio de Janeiro. Preprint arXiv:2601.22208.

Documenta falhas de raciocínio de modelos de linguagem em análise de causa raiz: em cenários multi-etapa e multiagente, erros iniciais se propagam em cascata. Recomenda diversificação precoce de hipóteses, verificação de autoconsistência e de suficiência de evidência, e orientação de domínio explícita. Contribui uma **taxonomia reutilizável de falhas** e um avaliador **LLM-as-a-Judge**.

Como se compara: opera sobre **dados textuais de nuvem**, não sobre evidência visual de teste. A taxonomia de falhas é diretamente reaproveitável na avaliação do agente; o alerta sobre cascata de erro reforça o desenho de oráculo híbrido.

### Linha de base industrial para a métrica de tempo de triagem

Relato de implantação da **Halodoc**: agente de análise de causa raiz em três camadas para CI/CD, com ~800 builds e 190 falhas por dia. Falhas previsíveis (relatório de cobertura ausente, problema de infraestrutura conhecido) são tratadas por regra, reservando o modelo para as que exigem raciocínio. Resultado: ~60% das falhas resolvidas de imediato e **tempo médio de triagem de 10–15 minutos para menos de um minuto**.

Uso no trabalho: é referência externa de magnitude para o ganho esperado na métrica de tempo de triagem, e sustenta a decisão de arquitetura de **não enviar toda evidência ao modelo** — triagem por regra antes da inferência reduz custo e alucinação.

### LGPD — documentos da ANPD localizados

- **Estudo Técnico sobre a Anonimização de Dados na LGPD: Análise Jurídica** (ANPD) — fixa o entendimento institucional e considera não apenas o agente responsável, mas **terceiros que, com esforços razoáveis, poderiam reidentificar** o conjunto.
- **Guia de Anonimização e Pseudonimização** (ANPD) — submetido a consulta pública, com definições técnicas e metodologias.

**Achado que fortalece o pilar de segurança**: massa de teste **pseudonimizada não sai do escopo da LGPD** — exige base legal, minimização e controle de acesso. Só a anonimização efetiva e irreversível afasta a lei. Como captura de tela preserva contexto visual que facilita reidentificação, o mascaramento de imagem é requisito, não boa prática opcional.

Checklist operacional derivado das fontes: mapear dados e fluxo · avaliar probabilidade de reidentificação · escolher técnica (supressão, generalização, embaralhamento, randomização, agregação) · **documentar o procedimento de forma auditável** · testar a irreversibilidade.

### Riscos de confiabilidade específicos de modelos de visão (2026)

Acrescentar à seção 5, com o mesmo peso do problema do oráculo:
- **Taxa de alucinação em legenda** (caption hallucination) em elevação — o modelo inventa contagem de objetos ou tendência de gráfico com a mesma fluência de um modelo textual. Mitigação: ancorar toda síntese gerada no log textual de origem.
- **Concordância de OCR mais baixa** em entradas ruidosas — relevante porque captura de tela contém texto pequeno.
- **Latência p99 e custo em alta resolução** — sequências completas de quadro de vídeo estouram orçamento mesmo quando a acurácia melhora. Reforça a triagem por regra antes da inferência.
- **Diferença entre aprovação em avaliação só-texto e com imagem** — não extrapolar resultado textual para multimodal.

### Alvo de publicação — situação atual

| Evento | Situação em 18/09/2026 |
|---|---|
| **SAST 2026** | Ocorreu de **08 a 12 de setembro de 2026** no IME-USP, São Paulo, dentro do CBSoft 2026. **Já passou.** |
| **SBQS 2026** | **10 a 13 de novembro de 2026**, Maringá/PR, estrato **A3**. Submissão da trilha principal encerrou em **17/08/2026**; WTDQS encerrou em 10/08 (resumo) e 17/08 (artigo). **Encerrado.** |

**Consequência prática**: o alvo realista é **SAST 2027** (CBSoft) ou **SBQS 2027**, com o Concurso de Trabalhos de Conclusão de Curso do SBQS como via mais direta. O calendário favorece: a defesa prevista para novembro de 2026 deixa a submissão madura para as chamadas de 2027.

### Ressalva editorial (conversar com o orientador)
Parte das referências de segurança vem de periódicos **MDPI** (*Information*, *Cryptography*, *Electronics*). São indexados e com revisão por pares real, mas **alguns programas brasileiros os veem com ressalva**. Onde a afirmação for central, apoiar também em IEEE, ACM, Elsevier, Springer ou Oxford.

### Limitação declarada do levantamento
Buscadores gerais e vários agregadores acadêmicos estavam inacessíveis ao ambiente automatizado; toda verificação foi por acesso direto a URLs primárias. Isso torna o **✅ confirmado** bastante sólido e deixa o resto **explicitamente marcado como pendente** em vez de preenchido por suposição — mas significa que existe literatura relevante que o levantamento não alcançou. **A cobertura de teses/dissertações BR é a parte mais fraca** (BDTD bloqueou): refazer à mão.
