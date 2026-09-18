---
type: research
parent: "[[work/projects/Acadêmico/TCC/TCC]]"
tags: [tcc, seguranca, engenharia-criptografica, 9-dimensoes]
scope: project
audience: human
source: pedro-vinicius
status: active
confidence: high
last_verified: 2026-09-18
---

# Engenharia Criptográfica — modelo de 9 dimensões (pesquisa Pedro Vinicius)

> Do anteprojeto formal `cc/TCC_Pedro_Ferreira_Engenharia_Criptografica.docx` — entregue como Projeto Final I, orientador Prof. Alexandre Neves Louzada, cronograma jun–nov/2026.
> **Papel no projeto conjunto**: dá a profundidade técnica do pilar 🔒 Segurança. Ver a junção com o dossiê em [[00-tese-e-escopo]] §2.

## Premissa

> A segurança de um sistema não depende só da força matemática do algoritmo. Arquitetura, gestão de chaves, geração de aleatoriedade, armazenamento de segredo, configuração de biblioteca e tratamento de erro podem comprometer a solução mesmo com primitivas reconhecidas (FERGUSON; SCHNEIER; KOHNO, 2010).

Falhas criptográficas resultam do **uso incorreto** de interfaces, protocolos e parâmetros — não da quebra dos algoritmos (LAZAR et al., 2014; EGELE et al., 2013). Com IA generativa produzindo código rápido, correção funcional não garante conformidade de segurança (PEARCE et al., 2022).

## As 9 dimensões

| Dimensão | Verificação principal | Aplicação à evidência de teste |
|---|---|---|
| **Requisitos** | Ativos, propriedades de segurança, restrições, critérios de aceite | Que evidência é ativo sensível? Screenshot com PII é ativo. |
| **Ameaças** | Agentes, superfícies, fronteiras de confiança, impactos | Enviar screenshot a API de LLM de terceiro **é atravessar fronteira de confiança** |
| **Seleção criptográfica** | Finalidade, algoritmo, parâmetros, protocolo, biblioteca aprovados | SHA-2/SHA-3 (integridade) · FIPS 186-5 (não-repúdio) · AES-GCM (repouso) · TLS 1.3 (trânsito) |
| **Arquitetura** | Separação entre domínio, políticas e provedores criptográficos | **É o pilar Arquitetura do TCC**: domínio não conhece provedor de cripto nem de VLM |
| **Gestão de chaves** | Geração, armazenamento, acesso, rotação, revogação, destruição (NIST SP 800-57) | Chave que assina a evidência — quem tem, como roda |
| **Implementação** | Uso seguro de APIs, aleatoriedade, tratamento de erro e segredo | Nonce de AES-GCM, erro que não vaza caminho interno |
| **Validação** | Testes, análise estática, inspeção, evidência de conformidade | Verificação de cadeia de custódia (hash encadeado/Merkle) |
| **Agilidade criptográfica** | Inventário, substituição, compatibilidade, plano de migração | **Métrica de arquitetura**: esforço para trocar primitiva ou provedor de VLM |
| **Uso de IA** | Contexto mínimo, restrições, rastreabilidade, revisão independente | IA lê a evidência, mas **não é árbitra** — suíte externa julga |

## Desenho experimental original (do anteprojeto)

Dois grupos: **controle** (IA recebe só o requisito funcional) × **experimental** (requisito + modelo de 9 dimensões). Constantes: modelo de IA e versão, parâmetros de geração, linguagem, dependências, ambiente. Prompts, respostas brutas, código, logs e relatórios preservados. Repetição definida em estudo piloto. Depois, **IA com instruções adversariais** procura fraquezas em ambiente isolado. **Nenhuma implementação é considerada segura por compilar ou passar em teste funcional** — julga a suíte externa.

⚠️ O anteprojeto é explícito: os cenários devem ser *"pequenos, equivalentes e deliberadamente delimitados... **sem depender de uma aplicação comercial completa**"*. Isso **exclui** construir um app web completo como objeto do experimento.

### 4 cenários previstos
**A** dados sensíveis (cifra autenticada, nonce, chave, controle de acesso) · **B** autenticação/integridade (assinatura/MAC, comparação segura, anti-replay) · **C** ciclo de vida de chaves (criação, rotação, revogação, recuperação) · **D** evolução pós-quântica (troca de mecanismo assimétrico por ML-KEM, avaliando isolamento e coexistência)

### Métricas
Conformidade (% requisitos/controles atendidos) · falhas criptográficas (quantidade/severidade) · robustez (testes negativos) · manutenibilidade (acoplamento, testabilidade) · **agilidade criptográfica** (mudanças para substituir mecanismo) · **rastreabilidade** (ameaça→requisito→decisão→controle→teste) · reprodutibilidade (prompts, versões, scripts, logs preservados)

### Questões de pesquisa do anteprojeto
- **QP1** Quais práticas, padrões e princípios reduzem falhas relacionadas ao uso de criptografia?
- **QP2** Abordagem estruturada melhora conformidade e segurança de sistemas produzidos com apoio de IA?
- **QP3** A abordagem mantém efetividade quando os requisitos criptográficos mudam (migração pós-quântica)?

## Ameaças à validade já declaradas

**Interna** — variabilidade das respostas do modelo de IA e diferenças não intencionais entre prompts; mitigação por controle de versão/parâmetros, repetição, critérios definidos antes da coleta. **Construto** — as métricas precisam representar segurança e qualidade de fato; cada indicador vinculado a referência e evidência observável. **Externa** — poucos cenários, uma linguagem, conjunto restrito de modelos. **Conclusão** — separação entre geração e avaliação, apresentação de resultado negativo, análise compatível com o tamanho da amostra.

## Referências (ABNT) já levantadas

- FERGUSON, N.; SCHNEIER, B.; KOHNO, T. *Cryptography Engineering*. Wiley, 2010.
- SOUPPAYA, M.; SCARFONE, K.; DODSON, D. *Secure Software Development Framework (SSDF) v1.1*. NIST SP 800-218, 2022.
- BARKER, E. *Recommendation for Key Management: Part 1 — General*. NIST SP 800-57 Part 1 Rev.5, 2020.
- LAZAR, D. et al. *Why does cryptographic software fail? A case study and open problems*. APSys, 2014.
- EGELE, M. et al. *An empirical study of cryptographic misuse in Android applications*. ACM CCS, 2013, p. 73–84.
- PEARCE, H. et al. *Asleep at the keyboard? Assessing the security of GitHub Copilot's code contributions*. IEEE S&P, 2022, p. 754–768.
- GAMMA, E. et al. *Design Patterns*. Addison-Wesley, 1995.
- SALTZER, J.; SCHROEDER, M. *The protection of information in computer systems*. Proc. IEEE, v.63, n.9, p.1278–1308, 1975.
- NIST. *FIPS 203 (ML-KEM)* · *FIPS 204 (ML-DSA)* · *FIPS 205 (SLH-DSA)*, 2024.
- RIVEST, R.; SHAMIR, A.; ADLEMAN, L. Comm. ACM, v.21, n.2, p.120–126, 1978. · SHOR, P. FOCS, 1994, p.124–134.

> Material adicional de pós-quântica (Shor, CRYSTALS-Kyber/Dilithium/SPHINCS+, benchmarks, UML, arquitetura em 3 camadas) em `cc/ATV7_Pedro_Ferreira_v5.docx` — escopo declarado como **superado** pelo próprio autor, reaproveitável apenas no cenário D / trabalhos futuros.
