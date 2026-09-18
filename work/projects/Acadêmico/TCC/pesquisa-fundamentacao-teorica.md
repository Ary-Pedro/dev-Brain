---
type: research
parent: "[[work/projects/Acadêmico/TCC/TCC]]"
tags: [tcc, fundamentacao, square, u-square, security-by-design, devsecops]
scope: project
audience: human
source: human+ia
status: active
confidence: high
last_verified: 2026-09-17
---

# Fundamentação Teórica — Pesquisa Consolidada

> Alimenta a Fase 1 ([[fase-1-—-fundamentação-teórica]], tasks 1.1–1.7) e é a base de **Cap. 2 — Fundamentação teórica** e **Cap. 4 — Metodologia** do TCC (ver [[manual-do-orientando-mapeamento]]).
> Migrado de `Documents/cc/notas.txt` — estava fora do vault, sem link com o projeto.

## Linha das 3 camadas (Segurança por Design → prática)

1. **Camada de princípios** — Saltzer & Schroeder (1975), *"The Protection of Information in Computer Systems"*. 8 princípios de design de segurança, ainda válidos: economia de mecanismo, fail-safe defaults, mediação completa, design aberto, separação de privilégio, menor privilégio, menor mecanismo comum, **aceitabilidade psicológica** (item 8 = ponte histórica entre Segurança e UX — raiz teórica de 1975 pro pilar UX do TCC).
2. **Camada de framework** — NIST SSDF (Secure Software Development Framework): 4 grupos de práticas — preparar a organização, proteger o software, produzir software bem protegido (modelagem de ameaças, revisão de código, testes de segurança), responder a vulnerabilidades. Aplicável a qualquer "SDLC implementation".
3. **Camada de prática** — DevSecOps: automação dessas práticas no pipeline CI/CD real. É aqui que entra **Shift-Left** — empurrar verificações de segurança pro início do processo, ao invés de deixá-las só no final.

**Onde o TCC se posiciona**: pega essa lógica de 3 camadas (já madura pra Segurança) e estende o mesmo raciocínio de integração-desde-o-design pros pilares Qualidade e UX — lacuna que nenhum framework isolado cobre.

## SDLC (Ciclo de Vida de Desenvolvimento de Software)

Fases clássicas, independentes de metodologia de gestão (ágil, cascata etc.):
1. Levantamento de requisitos
2. Modelagem/Design
3. Implementação
4. Testes
5. Deploy/Implantação
6. Manutenção

## Threat Modeling (fase de Modelagem técnica)

Exercício de imaginação estruturada — "se eu fosse atacante, como invadiria isso?" — feito **depois** de já existir um desenho do sistema (diferença de timing vs. SQUARE, que entra **antes**).

| Metodologia | Ideia central |
|---|---|
| **STRIDE** (Microsoft) | 6 categorias fixas: Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege |
| PASTA | perfil de atacante real primeiro, mapeia de trás pra frente |
| VAST | diagrama rápido por sprint, pensado pra times ágeis |
| Trike | mapeia permissões esperadas por papel, procura brechas |

**Decisão do TCC**: STRIDE, nas duas profundidades (ver U-SQUARE abaixo) — critérios: projeto individual (descarta VAST), sem simulação de ataque ponta a ponta (descarta PASTA), Trike menos documentado academicamente, e coerência estilística (mesmo checklist reaproveitado com mais profundidade na Modelagem técnica).

## SQUARE — Security Quality Requirements Engineering

MEAD; HOUGH; STEHNEY II (2005, SEI/Carnegie Mellon). Metodologia de 9 passos pra levantar/priorizar requisitos de segurança **na fase de Levantamento de Requisitos**, antes de qualquer modelagem. Justificativa de custo: corrigir defeito de requisito na implementação custa 10–200× mais do que corrigir no levantamento.

Precedente de extensão: **L-SQUARE** (ALVA; YOUNG, 2014, IEEE ESPRE) — SQUARE + compliance legal/regulatório. Prova que "estender o SQUARE" é prática aceita na literatura → viabilidade acadêmica direta pro U-SQUARE.

## 🎯 U-SQUARE — Contribuição Própria do TCC

> Não é literatura de terceiros — é a inovação que o TCC propõe.

**Nome**: seguindo a convenção do L-SQUARE, **U-SQUARE** = **U**ser experience + SQUARE (Qualidade já está no nome original).

**Objeção antecipada da banca (ISO/IEC 25010)**: Segurança e Usabilidade já são subcaracterísticas de Qualidade na norma, não pilares paralelos. **Resposta preparada**: a separação em 3 pilares evidencia fragmentação organizacional real (infosec, design/UX e qualidade-como-métrica-de-código tratados por equipes/processos separados) — é exatamente o problema que o método ataca.

**Ideia central**: uma única sessão de levantamento de requisitos (em vez de 3 processos isolados por pilar) onde cada requisito nasce etiquetado com qual(is) pilar(es) atende — expõe conflitos entre pilares ainda na fase de requisitos, quando são baratos de resolver.

### Camada 1 — 10 Perguntas Universais (sempre as mesmas, qualquer projeto)

**🔐 Segurança**
1. Que dados este sistema guarda cujo vazamento causaria dano real?
2. Quais papéis/atores existem, e o que cada um pode/não pode fazer?
3. Existe exigência legal/regulatória aplicável (LGPD, PCI-DSS etc.)?
4. Qual o impacto se o sistema ficar indisponível?

**✅ Qualidade**
5. Qual o volume/carga esperado de uso?
6. Qual criticidade de disponibilidade é exigida?
7. Quem vai manter o sistema depois, com que nível de experiência?

**🎨 UX**
8. Quem são os usuários reais (perfil, nível técnico, contexto de uso)?
9. Qual a tarefa crítica que não pode ter fricção nenhuma?
10. Que nível de fricção é aceitável em troca de mais segurança, e quem decide?

**Pergunta de fechamento** (gera a tabela de conflitos, aplicada a cada requisito): *"Este requisito, ao ser implementado, prejudica algum dos outros dois pilares? Se sim, qual é o ponto de equilíbrio aceitável?"*

### Camada 2 — Frameworks técnicos fixos por pilar (geram as perguntas específicas do projeto)

| Pilar | Framework | Fonte |
|---|---|---|
| 🔐 Segurança | STRIDE leve (6 categorias) | Microsoft |
| ✅ Qualidade | ISO/IEC 25010 (8 características) | ISO/IEC 25010:2011 |
| 🎨 UX | 10 Heurísticas de Nielsen | NIELSEN, 1994 |

**Por que ISO 25010** (não McCall/Boehm): cobre 26 de 28 características identificadas na literatura (MIGUEL; MAURICIO; RODRÍGUEZ, 2014); McCall/Boehm (anos 70) não tratam Segurança como característica própria — ISO 25010 já nasce com Segurança e Usabilidade oficiais.

**Por que Nielsen** (não Cognitive Walkthrough/WCAG): funciona sem protótipo pronto (Cognitive Walkthrough exige tela); avaliação heurística acha mais problemas com menor custo (JEFFRIES et al., 1991). WCAG não é inferior, é escopo diferente (acessibilidade) — pode entrar na Modelagem técnica.

### Linha do tempo — onde cada peça entra no SDLC

- **Levantamento de Requisitos**: Camada 1 (10 perguntas) → Camada 2 (STRIDE leve + ISO 25010 + Nielsen) → tabela de conflitos entre pilares.
- **Modelagem técnica**: Threat Modeling completo = **STRIDE versão profunda** (mesma lista, decidido item por item sobre o desenho já pronto — telas, banco de dados).

### Exemplo — tabela de requisitos (e-commerce, ilustrativo)

| Requisito | Segurança | Qualidade | UX |
|---|---|---|---|
| Autenticação em 2 fatores no login | ✅ | | ⚠️ fricção |
| Senha mínimo 12 caracteres + símbolos | ✅ | | ⚠️ fricção |
| Checkout em no máximo 3 cliques | | ✅ | ✅ |
| Sessão expira após 15 min de inatividade | ✅ | ⚠️ interrompe fluxo | ⚠️ |

**Resolução de conflito**: ex. "2FA obrigatório só pra ações sensíveis (troca de senha, compra), não pro login comum" — resolve Segurança sem destruir UX.

### Contribuição em relação à literatura

SQUARE original já prova que dá pra tratar Segurança como requisito de qualidade. O U-SQUARE vai além: **matriz explícita de conflitos entre pilares, resolvida na fase de requisitos** — lacuna que nem SQUARE, nem threat modeling, nem os trabalhos de UX isolados cobrem sozinhos. Até onde a pesquisa identificou, não existe extensão do SQUARE voltada a UX.

## Modelo de Engenharia Criptográfica Segura (aprofundamento do pilar Segurança)

> Vem do anteprojeto já estruturado com orientador (`TCC_Pedro_Ferreira_Engenharia_Criptografica.docx`) — ver [[fontes-de-referencia-seguranca]]. Não é método concorrente ao U-SQUARE: é a camada técnica que dá profundidade ao pilar 🔒 Segurança dentro do caso prático Segurança×Arquitetura.

**Hipótese**: abordagem estruturada de engenharia criptográfica (requisitos verificáveis, modelagem de ameaças, padrões de projeto, gestão de ciclo de vida de chaves, boas práticas, critérios objetivos de validação) produz mais conformidade de segurança e menos falhas do que desenvolvimento sem essas diretrizes — inclusive com código gerado por IA.

**Desenho experimental**: 2 grupos (controle = só requisito funcional; experimental = requisito + Modelo de Engenharia Criptográfica) — IA gera código nos dois; IA adversarial ataca em ambiente isolado; suíte externa de testes/análise estática julga, nunca a própria IA.

### As 9 dimensões do modelo

| Dimensão | Verificação principal |
|---|---|
| Requisitos | Ativos, propriedades de segurança, restrições, critérios de aceite |
| Ameaças | Agentes, superfícies de ataque, fronteiras de confiança, impactos |
| Seleção criptográfica | Finalidade, algoritmo, parâmetros, protocolo, biblioteca aprovados |
| Arquitetura | Separação entre domínio, políticas e provedores criptográficos |
| Gestão de chaves | Geração, armazenamento, acesso, rotação, revogação, destruição (NIST SP 800-57) |
| Implementação | Uso seguro de APIs, aleatoriedade, tratamento de erros e segredos |
| Validação | Testes, análise estática, inspeção, evidências de conformidade |
| Agilidade criptográfica | Inventário, substituição, compatibilidade, plano de migração |
| Uso de IA | Contexto mínimo, restrições, rastreabilidade, revisão independente |

### 4 cenários experimentais (compatíveis com Fase 1.5 / 2.6 / 3A.6 do roadmap)

- **A — dados sensíveis**: cifra autenticada, nonce, armazenamento de chave, controle de acesso.
- **B — autenticação/integridade**: assinatura/MAC, validação, comparação segura, anti-replay.
- **C — ciclo de vida de chaves**: criação, rotação, revogação, compatibilidade, recuperação.
- **D — evolução pós-quântica**: RSA → ML-KEM (ex-CRYSTALS-Kyber), isolamento e coexistência durante migração.

### Métricas previstas

Conformidade (% requisitos/controles atendidos) · falhas criptográficas (quantidade/severidade) · robustez (testes negativos) · manutenibilidade (acoplamento, testabilidade) · agilidade criptográfica (esforço de troca de mecanismo) · rastreabilidade (ameaça→requisito→decisão→controle→teste) · reprodutibilidade (artefatos preservados).

### Padrões pós-quânticos relevantes (NIST, 2024)

| Sigla nova | Sigla antiga | Função |
|---|---|---|
| ML-KEM (FIPS 203) | CRYSTALS-Kyber | Encapsulamento de chaves, base em reticulados (LWE) |
| ML-DSA (FIPS 204) | CRYSTALS-Dilithium | Assinatura digital, mesma família de reticulados |
| SLH-DSA (FIPS 205) | SPHINCS+ | Assinatura digital, baseada em hash — mais conservadora, assinaturas maiores |

## Referências (ABNT) — já levantadas

- SALTZER, J.; SCHROEDER, M. *The Protection of Information in Computer Systems*. 1975.
- MEAD, N.; HOUGH, E.; STEHNEY II, T. *Security Quality Requirements Engineering (SQUARE) Methodology*. SEI/CMU, 2005.
- ALVA, A.; YOUNG, L. *L-SQUARE: Preliminary Extension of the SQUARE Methodology to Address Legal Compliance*. IEEE ESPRE, 2014. DOI: 10.1109/ESPRE.2014.6890524.
- ISO/IEC 25010:2011. *Systems and software Quality Requirements and Evaluation (SQuaRE)*. Geneva: ISO, 2011.
- MIGUEL, J.; MAURICIO, D.; RODRÍGUEZ, G. *A Review of Software Quality Models for the Evaluation of Software Products*. IJSEA, v.5, n.6, 2014.
- NIELSEN, J. *10 Usability Heuristics for User Interface Design*. NN/g, 1994.
- JEFFRIES, R.; MILLER, J.; WHARTON, C.; UYEDA, K. *User Interface Evaluation in the Real World: A Comparison of Four Techniques*. CHI, 1991.

> Nota: "SQuaRE" da norma ISO/IEC 25010 ≠ método SQUARE (MEAD et al., 2005) — siglas parecidas, origens diferentes. Não confundir no texto.

**Referências adicionais do anteprojeto formal (Modelo de Engenharia Criptográfica):**
- FERGUSON, N.; SCHNEIER, B.; KOHNO, T. *Cryptography Engineering: Design Principles and Practical Applications*. Wiley, 2010.
- SOUPPAYA, M.; SCARFONE, K.; DODSON, D. *Secure Software Development Framework (SSDF) v1.1*. NIST SP 800-218, 2022.
- BARKER, E. *Recommendation for Key Management: Part 1 — General*. NIST SP 800-57 Part 1 Rev.5, 2020.
- LAZAR, D. et al. *Why does cryptographic software fail? A case study and open problems*. APSys, 2014.
- EGELE, M. et al. *An empirical study of cryptographic misuse in Android applications*. ACM CCS, 2013.
- PEARCE, H. et al. *Asleep at the keyboard? Assessing the security of GitHub Copilot's code contributions*. IEEE S&P, 2022.
- GAMMA, E. et al. *Design Patterns: Elements of Reusable Object-Oriented Software*. Addison-Wesley, 1995.
- NIST. *FIPS 203 (ML-KEM)*, *FIPS 204 (ML-DSA)*, *FIPS 205 (SLH-DSA)*. 2024.
- RIVEST, R.; SHAMIR, A.; ADLEMAN, L. *A method for obtaining digital signatures and public-key cryptosystems*. Comm. ACM, 1978.
- SHOR, P. *Algorithms for quantum computation: discrete logarithms and factoring*. FOCS, 1994.
