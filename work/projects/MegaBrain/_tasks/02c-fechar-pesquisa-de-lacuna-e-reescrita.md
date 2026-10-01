---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-live-story-flow-20260929"
id: "mb-gap-search-rewrite-20260929"
title: "Fechar ciclo de lacuna, candidatos e reescrita"
type: "subtask"
status: "in-progress"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["api", "historias", "collector", "e2e", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-real-group-synopsis-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T21:26:00-03:00"
---

# Fechar ciclo de lacuna, candidatos e reescrita

Project: [[MegaBrain|MegaBrain]]
Parent: [[02-fluxo-real-collector-ate-sinopse|P1 — Fechar integração real Collector → história e enriquecimento]]

## Resultado esperado

Validar descrição breve e detalhada, geração de termos, pesquisa local em blocos existentes e descoberta exploratória simultânea no Collector, seleção humana e revisão da história anterior com novas referências.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Busca retorna candidatos por bloco com categoria, texto disponível, query, domínio, data e truncamento; mantém fontes separadas até seleção humana.
- [ ] Remover fonte da história e pedir pendência nova não apaga outras referências nem exige novo vídeo por fonte.
- [ ] Reescrita integra história antiga, lacuna e referências selecionadas; registra nova versão e não copia conteúdo literal das fontes.
