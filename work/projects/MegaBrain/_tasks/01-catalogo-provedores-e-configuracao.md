---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId:
id: mb-provider-catalog-20260929
title: P1 — Catálogo e configuração clara de provedores por modalidade
type: task
status: blocked
priority: high
start: 2026-09-29
due: ""
progress: 60
assignees:
  - "[[pedro cezar]]"
tags:
  - provedores
  - ux
  - integracao
  - backlog-2026-09-29
subtaskIds:
  - "[[01a-inventariar-provedores-por-modalidade|Inventariar provedores e capacidades por modalidade]]"
  - "[[01b-configurar-provedor-no-painel|Simplificar configuração de provedor no painel]]"
  - "[[01c-custo-cotas-e-qualificacao-de-rotas|Exibir custo, cotas e qualificação real das rotas]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T04:02:00-03:00
---

# P1 — Catálogo e configuração clara de provedores por modalidade

Project: [[MegaBrain|MegaBrain]]

## Resultado esperado

Tornar configuração de IA compreensível e honesta. Organizar provedores por função (texto, imagem, áudio, vídeo), em vez de separar “grátis/pago”. Registrar capacidade, preço/cota e estado por rota, com instrução para o usuário configurar as próprias credenciais. OmniRoute foi apenas referência de UX; não deve aparecer como serviço ofertado nem ser configurado. Adapter OpenAI-compatible genérico só entra se houver suporte real e configuração explícita.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Subtasks

- [ ] [[01a-inventariar-provedores-por-modalidade|Inventariar provedores e capacidades por modalidade]]
- [ ] [[01b-configurar-provedor-no-painel|Simplificar configuração de provedor no painel]]
- [ ] [[01c-custo-cotas-e-qualificacao-de-rotas|Exibir custo, cotas e qualificação real das rotas]]


## Review do grupo 01 — 2026-10-02 04:01 -03:00

- 01a e 01b continuam `done` após inventário e auditoria live do setup; 01c revisada e bloqueada pelos critérios de custo/qualificação/artefato ainda incompletos.
- O produto está organizado por modalidade; OmniRoute segue fora do catálogo funcional; adapter OpenAI-compatible só é opção genérica realmente implementada. Preços públicos conhecidos são fonteados; preço/cota/crédito desconhecidos aparecem como desconhecidos e exigem consentimento por operação.
- Group review reprova conclusão total porque nenhuma geração nova gerou artefato útil/custo verificável; corrigir transparência não prova qualidade. Grupo retorna `in-review → blocked`; seguir backlog não dependente.
