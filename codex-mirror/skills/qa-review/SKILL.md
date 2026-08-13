---
name: qa-review
description: Gate de QA padronizado (ISO/IEC 25010) — valida prontidão de entrega nas 6 dimensões de qualidade (adequação funcional, confiabilidade, usabilidade, performance, segurança, manutenibilidade) com traceability requisito↔teste, tipos de evidência e exit criteria. Use ao validar entrega, "QA", "teste", "qualidade", "critério de aceite". Orquestra /code-audit + /release-readiness e pareia com o agent qa-engineer. Decisão defensável por critério mensurável, não subjetiva.
---

# /qa-review — gate de QA (ISO 25010)

Antes: leia `~/devSpace/dev-Brain/know/testing.md`. Avaliação **mapeada a critério**, não opinião.

## Quando usar
Validar prontidão de uma entrega/feature; "QA", "aceite", "qualidade", "test plan".

## 6 dimensões (ISO/IEC 25010)
1. **Adequação funcional** — faz o que foi especificado; requisitos ↔ casos de teste (traceability explícita).
2. **Confiabilidade** — trata erro/borda/falha; recupera; sem crash silencioso.
3. **Usabilidade** — fluxo claro, 4 estados de tela, a11y ([[frontend]]).
4. **Performance** — dentro do orçamento; sem N+1/hot path ([[performance]]).
5. **Segurança** — authz, input, segredo, dados sensíveis ([[security]]).
6. **Manutenibilidade** — legível, testado, sem dívida nova ([[code-style]]).

## Evidência exigida (conforme aplicável)
Testes unit do que mudou · cobertura de integração · automação de UI · verificação estática (lint/type/security) · documentação de defeito. Sem evidência ⇒ não passa.

## Exit criteria
Comportamento crítico validado · nenhum defeito blocker aceito em silêncio · evidência suficiente p/ assinar. Achados estratificados **P0/P1/P2**.

## Guardrails / Validação
Rode /code-audit (dimensões técnicas) + /release-readiness (rollout) como sub-passos. Confirme cada "passou" contra artefato real.

## Saída
Matriz requisito↔teste + status por dimensão + P0/P1/P2 + **APROVADO / REPROVADO / APROVADO-com-ressalva** + evidência citada.
