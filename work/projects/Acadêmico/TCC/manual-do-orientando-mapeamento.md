---
type: reference
parent: "[[work/projects/Acadêmico/TCC/TCC]]"
tags: [tcc, manual-do-orientando, estrutura-academica, abnt]
scope: project
audience: human
source: human
status: active
confidence: high
last_verified: 2026-09-18
---

# Manual do Orientando — mapeamento pro TCC

> **Regra máxima.** Original: `Documents/cc/Manual do Orientando.docx`. Ele tem precedência sobre qualquer planejamento deste vault — e o **regulamento do curso tem precedência sobre ele**. Este arquivo só traduz a estrutura genérica pro conteúdo deste projeto.

## Estrutura × onde buscar o conteúdo

| Capítulo | O que o Manual exige | Fonte no projeto |
|---|---|---|
| **Resumo** | 5 frases: contexto · problema · proposta · método · resultado. Sem citação, sem sigla não definida. 150–500 palavras (NBR 6028). 3–5 palavras-chave que não repitam o título | escrever por **último** |
| **Cap.1 Introdução** | 7 perguntas + objetivo geral + 3–5 específicos (verbo infinitivo verificável) + organização do texto | [[00-tese-e-escopo]] §2–4 |
| **Cap.2 Fundamentação** | Só conceitos que reaparecem depois (**teste do corte**). Todo conceito com referência ao trabalho de origem. Nunca o que *você* fez | [[pesquisa-evidencia-teste-ia]] §3–5 (normas, cripto aplicada, estado da arte em VLM) + [[pesquisa-fundamentacao-teorica]] |
| **Cap.3 Trabalhos relacionados** | 5–10 trabalhos, **4 movimentos cada** (propõe / como funciona / o que achou / **como se compara ao seu**) + tabela comparativa fechando | [[pesquisa-evidencia-teste-ia]] §8 — Fagundes & Teixeira, Marques et al., Nogueira, AXNav, Owl Eyes/Nighthawk, Qassem, Alegroth & Borjesson. **Material suficiente já levantado.** |
| **Cap.4 Metodologia** | Classificar a pesquisa (objetivo/abordagem/procedimento) + QPs numeradas + participantes + instrumentos + coleta + análise. **Escrito no passado.** | DSR (Hevner/Peffers) + experimento controlado (Wohlin) — [[pesquisa-evidencia-teste-ia]] §7; QP1–QP3 em [[00-tese-e-escopo]] §4 |
| **Cap.5 Resultados e discussão** | Resultado **sem** interpretação; discussão separada. **Cada QP respondida explicitamente, na ordem**, idealmente com subtítulo por questão. Retomar os trabalhos relacionados | Métricas de [[pesquisa-evidencia-teste-ia]] §4 (tempo de triagem, cobertura de evidência revisada, precisão/recall) |
| **Cap.6 Ameaças à validade** | Interna · externa · construto · conclusão — **cada uma com mitigação** | [[pesquisa-evidencia-teste-ia]] §5 (oráculo, não-determinismo, flakiness, alucinação, custo) — já está tudo mapeado |
| **Cap.7 Conclusão** | 7 movimentos, **nenhum resultado novo** | síntese |

## As 7 perguntas do Cap.1 — respostas já disponíveis

1. **Contexto?** Teste de software gera massa crescente de evidência visual (screenshot, vídeo, log) que ninguém lê.
2. **Problema, em uma frase que dê pra discordar?** *A evidência produzida pela execução de teste é armazenada e não interpretada: nenhuma ferramenta a lê, após a execução, com visão computacional — e nenhuma norma diz como protegê-la quando ela contém dado pessoal visível.*
3. **Como a literatura tratou?** Detecção visual de defeito (Owl Eyes → Nighthawk), agentes GUI com VLM, geração de teste multimodal (Fagundes & Teixeira). Panorama curto; detalhe no Cap.3.
4. **Lacuna?** 34 ferramentas levantadas, **0** que leem evidência pós-execução com IA/CV. Nenhum pipeline "evidência → informação acionável" na literatura. PII em evidência visual não coberta por ASVS/27002/LGPD.
5. **Proposta?** Arquitetura de pipeline com agente de visão computacional que lê a evidência e devolve relatório estruturado, sob requisitos de integridade criptográfica e conformidade à 29119-3.
6. **Como foi avaliado?** Experimento controlado dentro do ciclo DSR: relatório tradicional (Allure) × relatório com síntese gerada; modelagem de ameaças; checklist 29119-3.
7. **Resultado?** A preencher após a avaliação — com número.

**Objetivo geral (rascunho):** *projetar e avaliar uma arquitetura de pipeline que transforme evidência de teste já executada em relatório acionável, preservando integridade e conformidade normativa.*

## Regras do Manual que já mordem este projeto

- **Pessoa do verbo** — combinar com orientador **antes** do Cap.1. Trocar depois dá muito trabalho.
- **Metodologia no passado** — o anteprojeto usa futuro (é anteprojeto); a monografia narra o que foi feito.
- **Decisões "feias" entram** — dado descartado, ajuste no meio do caminho, participante que desistiu. Omitir é o que compromete a metodologia.
- **Publicar artefatos** — script, dataset de evidência, questionário, repositório. "Vale muito na avaliação e é o que torna o trabalho verificável."
- **IA generativa** — consultar o regulamento do curso; onde permitido, **declarar o que foi usado e para quê**. E: *"Verifique cada referência, uma por uma"*. O dossiê já faz isso (33/33 verificadas) e lista em [[pesquisa-evidencia-teste-ia]] §10 **exatamente o que ainda falta conferir à mão**.
- **Afirmação forte precisa de dono** — "0 ferramentas leem evidência pós-execução" é afirmação forte: apresentar como resultado do levantamento próprio, com método declarado (34 ferramentas, 4 grupos, critério de classificação), não como fato universal.
- **Figura/tabela** — título **acima**, fonte **abaixo**, citada e comentada no texto, legível em preto e branco. Tabela = dado numérico, laterais abertas; Quadro = texto, fechado por bordas. **A banca cobra essa diferença.**
- **Números** — por extenso de um a dez, algarismos a partir de 11; nunca iniciar frase com algarismo.

## Checklist final (§14) — itens com risco já identificado aqui

- [ ] Nenhum conceito da fundamentação ficou sem uso posterior (teste do corte)
- [ ] Cada trabalho relacionado tem o **4º movimento** (comparação), não só resumo
- [ ] Cada QP respondida nos Resultados, na ordem
- [ ] Ameaças à validade **com mitigação** cada uma
- [ ] Referências conferidas uma a uma — ver pendências em [[pesquisa-evidencia-teste-ia]] §10
- [ ] Números de benchmark **não** citados como estado da arte atual (são valores de lançamento 2023–2025)
- [ ] "Quatro métricas DORA" **não** aparece no texto — são cinco desde a revisão do modelo
- [ ] Pessoa do verbo consistente do início ao fim
- [ ] PDF gerado e lido na versão final, não só o arquivo-fonte
