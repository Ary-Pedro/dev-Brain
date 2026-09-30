---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-runtime-data-release-20260929"
id: "cl-current-runtime-baseline-20260929"
title: "Levantar runtime e banco reais em modo seguro"
type: "subtask"
status: "in-progress"
priority: "high"
start: "2026-09-30"
due: ""
progress: 20
assignees: ["[[pedro cezar]]"]
tags: ["runtime", "dba", "release", "backlog-2026-09-29"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T12:07:00-03:00"
---

# Levantar runtime e banco reais em modo seguro

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[01-estado-runtime-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]

## Resultado esperado

Após iniciar a stack com a configuração preservada, registrar versões/imagens, health, ledger migrations, conectividade, contagens agregadas por fonte/categoria/job/knowledge e erros recentes; não consultar banco de forma destrutiva.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite
- [ ] Baseline inclui schema/ledger, tabelas e invariantes de coleta versus conhecimento; cada contagem identifica query, instante e ambiente.
- [ ] Fixtures P0 ficam limitadas a regressão determinística; não entram como evidência de qualidade/recall do acervo.
- [ ] Baseline inclui schema/ledger, tabelas e invariantes de coleta versus conhecimento; cada contagem identifica query, instante e ambiente.
- [ ] Fixtures P0 ficam limitadas a regressão determinística; não entram como evidência de qualidade/recall do acervo.

- [ ] Relatório distingue observação atual de dados anteriores (por exemplo, baseline 47.813 candidatos/4.246 crawl queue é de 24/09, não estado atual).
- [ ] Não são emitidos texto-fonte, API keys ou dados sensíveis; queries são read-only e sem alteração de estado.
- [ ] Se infra não levantar, resultado informa falha exata e não converte falta de acesso em ausência de dados.
