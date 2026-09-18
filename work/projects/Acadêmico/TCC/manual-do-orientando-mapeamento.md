---
type: reference
parent: "[[work/projects/Acadêmico/TCC/TCC]]"
tags: [tcc, manual-do-orientando, estrutura-academica, abnt]
scope: project
audience: human
source: human
status: active
confidence: high
last_verified: 2026-09-17
---

# Manual do Orientando — Mapeamento pro TCC

> **Regra**: o Manual do Orientando (`Documents/cc/Manual do Orientando.docx`) tem precedência sobre qualquer planejamento informal deste vault. Em divergência, o manual (ou o regulamento do curso, que tem precedência sobre o manual) vence. Este arquivo só traduz a estrutura genérica do manual pro conteúdo específico deste TCC — não o substitui.

## Estrutura padrão × conteúdo já levantado

| Capítulo (manual) | O que precisa responder | Onde já está no vault |
|---|---|---|
| **Resumo** | Contexto, problema, proposta, método, resultado — 5 frases, sem citação | escrever por último |
| **Cap. 1 — Introdução** | 7 perguntas obrigatórias (ver abaixo) | [[0.1-—-problema-da-aplicação]], notas soltas ("segurança tem relação direta com arquitetura...") |
| **Cap. 2 — Fundamentação teórica** | só conceitos usados depois — teste do corte | [[pesquisa-fundamentacao-teorica]] (SDLC, Security by Design, DevSecOps, Shift-Left, SQUARE) |
| **Cap. 3 — Trabalhos relacionados** | 5–10 trabalhos, 4 movimentos cada, tabela comparativa fechando | [[1.7-—-estado-da-arte]] — ainda não preenchido |
| **Cap. 4 — Metodologia/Proposta** | detalhe suficiente pra alguém repetir | **U-SQUARE** em [[pesquisa-fundamentacao-teorica]] + Fase 2/3 (design, arquitetura, implementação) do [[tcc-plan]] |
| **Cap. 5 — Resultados e discussão** | resultado sem interpretação, depois discussão separada | Fase 4 (testes: cobertura, SAST/Trivy, OWASP ZAP, usabilidade) |
| **Cap. 6 — Ameaças à validade** | interna, externa, construto, conclusão | a escrever no fim — ex.: amostra de teste de usabilidade pequena (3–5 pessoas) é limitação de validade externa |
| **Cap. 7 — Conclusão** | 7 movimentos, nenhum resultado novo | Fase 5 (5.3) |

## Cap. 1 — as 7 perguntas obrigatórias, respondidas com o que já existe

1. **Contexto amplo → recorte específico?** Web apps pra cliente final na era da IA: perda de confiança do usuário em plataformas por falta de processo e segurança.
2. **Problema em uma frase (que dê pra discordar)?** *"Aplicações web para cliente final tratam Segurança, Qualidade e UX como processos isolados e tardios no ciclo de desenvolvimento, gerando retrabalho, vulnerabilidades e produtos que não atendem plenamente o usuário."* — precisa ser testada/refinada com o orientador.
3. **Como a literatura tratou isso até agora?** SQUARE resolve Segurança-como-requisito; L-SQUARE estende pra Legal; nenhum estende pra UX. Detalhe fica pro Cap. 3.
4. **Por que as soluções existentes não bastam (a lacuna)?** Nenhum framework integra os 3 pilares numa única sessão de requisitos com matriz de conflito explícita.
5. **Proposta (2–3 frases, sem detalhe técnico)?** Método U-SQUARE — SQUARE estendido pra Segurança + Qualidade + UX — aplicado ponta a ponta no SDLC de uma aplicação web de exemplo.
6. **Como foi avaliado?** A decidir com orientador — provável: estudo de caso (aplicar U-SQUARE na app construída) + testes técnicos (SAST, OWASP ZAP, cobertura) + teste de usabilidade com usuários reais (3–5 pessoas, Fase 4.5).
7. **Que resultado essa avaliação produz?** A definir após Fase 4 — meta: nenhuma vulnerabilidade crítica, cobertura >80%, usuários completam tarefa crítica sem instrução.

**Objetivo geral** (verbo infinitivo, verificável): *propor e avaliar um método de levantamento de requisitos (U-SQUARE) que integre Segurança, Qualidade e UX no ciclo de vida de uma aplicação web.*
**Objetivos específicos** (rascunho, ajustar com orientador): estender o SQUARE incorporando UX; aplicar o método na construção de uma aplicação de exemplo; avaliar a aplicação via testes de segurança, qualidade e usabilidade; identificar conflitos entre pilares e suas resoluções.

## Pontos de atenção que o manual força a decidir cedo (evitar retrabalho)

- **Pessoa do verbo**: combinar com orientador ANTES do Cap. 1 (1ª pessoa plural vs. impessoal) — trocar depois é caro.
- **Cap. 2 é só o que já existia antes do TCC** — U-SQUARE (contribuição própria) NÃO entra no Cap. 2, entra no Cap. 4 (Metodologia/Proposta). [[pesquisa-fundamentacao-teorica]] já separa isso ("Contribuição Própria do TCC" com aviso explícito).
- **Cap. 3 exige 4º movimento** (comparação com o seu trabalho) por cada item de [[1.7-—-estado-da-arte]] — não basta resumir os 5-10 trabalhos.
- **Metodologia no passado, projeto no futuro** — enquanto o TCC ainda está em planejamento ([[tcc-plan]] usa futuro/imperativo de propósito), o texto final do Cap. 4 precisa narrar no passado o que foi de fato feito.
- **Publicar artefatos** (scripts, questionário de usabilidade, repositório) — relevante pra Fase 4.5 (teste de usabilidade) e Fase 4.7 (CI/CD): guardar tudo desde já.
- **IA generativa**: consultar regulamento do curso sobre declaração de uso; toda referência gerada por IA (inclusive as listadas em [[pesquisa-fundamentacao-teorica]]) precisa ser conferida uma a uma (DOI, autor, ano, existência real) antes de entrar no texto final.

## Checklist final do manual (seção 14) — usar antes de qualquer entrega ao orientador

Ver lista completa no docx original. Resumo dos itens que já têm risco identificado neste projeto:
- [ ] Cap. 2 não deve conter nenhum conceito sem uso posterior (teste do corte) — revisar [[pesquisa-fundamentacao-teorica]] no fim.
- [ ] Cap. 3 com 4º movimento em cada trabalho, não só resumo.
- [ ] Toda referência de IA conferida uma a uma (DOI/autor/ano/existência).
- [ ] Pessoa do verbo consistente do início ao fim.
- [ ] Toda figura/tabela citada e comentada no texto (diagramas da Fase 2 e 5.4).
