---
type: decision-needed
parent: "[[work/projects/Acadêmico/TCC/TCC]]"
tags: [tcc, risco, orientador]
scope: project
audience: human
source: ia-analise
status: open
confidence: high
last_verified: 2026-09-17
---

# ⚠️ Conflito de escopo — decidir com o orientador ANTES de continuar

Encontrei **dois anteprojetos diferentes** nos seus documentos, com títulos e métodos distintos. Precisa resolver qual está valendo antes de qualquer redação final — senão o TCC fica com fundamentação de um projeto e implementação de outro.

## Linha do tempo reconstruída

1. **`ATV7_Pedro_Ferreira_v5.docx`** — *"Vulnerabilidade do RSA frente à Computação Quântica"*. App demonstrativa RSA vs. CRYSTALS-Kyber/Dilithium/SPHINCS+, Shor via Qiskit. **Marcado como superado no próprio texto**: *"o escopo foi deslocado de uma demonstração centrada em RSA e criptografia pós-quântica para uma investigação sobre engenharia criptográfica aplicada à qualidade de software"* (seção Atividades Realizadas).
2. **`TCC_Pedro_Ferreira_Engenharia_Criptografica.docx`** — *"Engenharia Criptográfica Aplicada à Qualidade de Software: uma Abordagem Baseada em Padrões, Boas Práticas e Validação Assistida por IA"*. **Anteprojeto formal já estruturado**: orientador (Prof. Alexandre Neves Louzada), banca, cronograma jun–nov/2026, hipótese, 3 questões de pesquisa, modelo de 9 dimensões, experimento com IA como agente desenvolvedor e agente adversarial. Tem aparência de documento entregue/em avaliação na disciplina Projeto Final I.
3. **Vault Obsidian (`tcc-plan.md`, `TCC.md`, `notas.txt`)** — criado/editado **15–17/09/2026** (mais recente que o docx). Propõe outro método: **U-SQUARE**, SQUARE estendido pra Segurança+Qualidade+UX, aplicado a uma aplicação web de exemplo (3 páginas, review de segurança assistida por IA).

**Os dois métodos (#2 e #3) não são a mesma proposta.** #2 mede "código gerado por IA com/sem modelo de engenharia criptográfica" (experimento controlado, sem pilar UX). #3 mede "requisitos levantados com/sem U-SQUARE" (foco em requisitos, com pilar UX explícito). Dá pra integrar os dois (ex.: U-SQUARE no levantamento de requisitos + modelo de 9 dimensões de #2 na parte de Segurança/criptografia da implementação), mas isso **precisa virar uma frase explícita no Cap.1** do TCC, não ficar implícito.

## Recomendação prática

- Se o anteprojeto (#2) já foi **entregue e aprovado** pelo orientador → ele é a base formal; U-SQUARE (#3) entra como uma sub-contribuição dentro do Cap.4 (na parte de "Requisitos" do modelo de 9 dimensões), não como método concorrente.
- Se ainda não foi entregue, ou o orientador já sinalizou abertura pra pivotar → decidir explicitamente qual vira o Cap.1/Cap.4 do TCC final, e mover o outro pro histórico ("Atividades Realizadas" / anexo).
- Ver [[pesquisa-fundamentacao-teorica]] — já organizada pra aceitar os dois (seção "U-SQUARE" e seção "Modelo de Engenharia Criptográfica").

**Ação**: levar este ponto pro orientador na próxima reunião. Sem isso resolvido, qualquer redação de Cap.1–4 corre risco de retrabalho total.
