---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-script-quality-20260929"
id: "mb-script-quality-review-20260929"
title: "Aprimorar gate literário e revisão humana"
type: "subtask"
status: "in-progress"
priority: "high"
start: ""
due: ""
progress: 20
assignees: ["[[pedro cezar]]"]
tags: ["roteiro", "qualidade", "workflow", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-script-contract-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T22:10:00-03:00"
---

# Aprimorar gate literário e revisão humana

Project: [[MegaBrain|MegaBrain]]
Parent: [[03-roteiro-completo-e-qualidade-editorial|P1 — Garantir roteiro completo, campo a campo, com aprovação humana]]

## Resultado esperado

Revisar critérios do quality gate para completude, causalidade, coerência, voz, ritmo, cenas executáveis e adequação ao perfil; expor pendências sem esconder texto final atrás de blocos técnicos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Gate relaciona cada falha a campo/cena e sugere ação; não aprova campos ausentes com nota média.
- [ ] Histórico preserva versões e registra pessoa/aprovação vinculada à versão atual.
- [ ] Editar briefing, seleção ou direção invalida apenas gates/aprovações afetados e exige validação atual.

## Falha real do gate — 2026-09-30 22:10 -03:00

- Workflow real `content-idea-263-narrative` concluiu com script 14 e `quality_gate.passed=true` (11 checks), mas revisão editorial humana reprovou o resultado; `approval_status=gated`, sem aprovação nem produção.
- O roteiro termina com João **decidindo** trabalhar para recuperar a confiança, sem ação verificável de reparação nem consequência/recuperação mostrada. O `outline.cliffhanger` já afirma recuperação da confiança: contradição entre planejamento e cenas. `hook` e `cta` são genéricos.
- Em seis cenas, `scene_spec.universe=null`, `visible_characters=[]` e `character=null`, embora as instruções visuais descrevam João; o universo associado à história não foi materializado no contrato das cenas. Gate atual confunde preenchimento estrutural/indicadores lexicais com conclusão causal e executabilidade visual.
- Causa no código: `_has_problem_and_payoff` aceita `decide`, `escolhe`, `continua` e `aprende` como payoff; `_concrete_hook` exige apenas quatro palavras; validação de elenco só roda com `spec.universe`, mas o vínculo da ideia (`universe_id=40`) não entrou no roteiro 14 (`universe_id=null`).
- Próximo gate: rejeitar payoff apenas prometido; verificar coerência do último beat com conclusão e gancho; validar personagens visíveis e universo em cenas conforme perfil. Testar em roteiro real e regressões antes de mover para `in-review`.
