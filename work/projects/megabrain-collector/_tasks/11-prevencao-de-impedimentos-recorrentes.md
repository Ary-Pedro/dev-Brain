---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: cl-prevent-blockers-20261002
title: P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)
type: task
status: todo
priority: high
start: ""
due: ""
progress: 0
assignees:
  - "[[pedro cezar]]"
tags:
  - prevencao
  - processo
  - backlog-2026-10-02
subtaskIds:
  - "[[11a-producao-autorizada-de-conhecimento-sem-travar|Destravar a produção de conhecimento real: autorização, preflight e execução sob controle do dono]]"
  - "[[11b-fila-de-aprovacao-de-dominios-em-lote|Escoar a aprovação de domínios: fila de revisão em lote, quota padrão e política por tipo de domínio]]"
  - "[[11c-esquema-recuperacao-e-ci-com-postgres|Recuperação alinhada ao schema atual e CI obrigatório com PostgreSQL descartável]]"
  - "[[11d-retencao-completa-e-expurgo-de-derivados|Fechar retenção: prazo padrão, texto integral em research_materials e janela de expiração de 23/10]]"
  - "[[11e-medicao-operacional-sem-bloqueio|Medições operacionais sem depender de chave manual: probe autenticado, SLOs e baseline sob carga]]"
  - "[[11f-diagramas-e-documentos-sempre-no-head|Diagramas Makesure/C4 e documentos derivados com prova de frescor contra o HEAD]]"
  - "[[11g-integracao-e-release-sem-divergencia-de-arvores|Integração e release: unificar worktrees, runtime e árvore local; checklist de deploy]]"
  - "[[11h-gate-de-revisao-evidencia-antes-de-done|Gate de revisão: critérios [x] só com evidência reproduzível e dependências refletidas nos cards-pai]]"
dependencies: []
createdAt: 2026-10-02T09:00:00-03:00
updatedAt: 2026-10-02T09:00:00-03:00
---

# P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)

Project: [[megabrain-collector|megabrain-collector]]
Project: [[megabrain-collector|megabrain-collector]]
## Resultado esperado
Cada impedimento do backlog tem uma causa raiz tratada e um controle que impede a repetição. Este pai agrupa 8 subcards, um por causa raiz; os cards bloqueados originais voltam ao fluxo quando o subcard correspondente fecha.

## Mapa impedimento → subcard
| Impedimento | Cards bloqueados | Subcard |
|---|---|---|
| Sem evidência factual / LLM sem autorização | 03b, 01b, 02d, 03c, 04a-c, 06b/c, 10b/d, decidir-semântica | [[11a-producao-autorizada-de-conhecimento-sem-travar]] |
| 0 domínios aprovados / 50.024 pendentes | 05b, 05, 09c | [[11b-fila-de-aprovacao-de-dominios-em-lote]] |
| Recovery vs schema; testes só em SQLite | 01b | [[11c-esquema-recuperacao-e-ci-com-postgres]] |
| Retenção incompleta; expiração em 23/10 | 09b, 09 | [[11d-retencao-completa-e-expurgo-de-derivados]] |
| Medição sem chave/baseline | 08a, 07c | [[11e-medicao-operacional-sem-bloqueio]] |
| Diagramas atrasados (auditoria) | 07a, 07 | [[11f-diagramas-e-documentos-sempre-no-head]] |
| Árvores divergentes / sem release | todos os merges | [[11g-integracao-e-release-sem-divergencia-de-arvores]] |
| Done sem prova; pais desalinhados | todos | [[11h-gate-de-revisao-evidencia-antes-de-done]] |

## Critérios de aceite
- [ ] Os 8 subcards `done` com revisão independente.
- [ ] Nenhum card `blocked` sem `bloqueado-por` e próximo passo executável.
