---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-knowledge-pipeline-20260929"
id: "cl-human-entity-review-20260929"
title: "Fechar revisão humana de resolução de entidades"
type: "subtask"
status: "in-progress"
priority: "high"
start: ""
due: ""
progress: 20
assignees: ["[[pedro cezar]]"]
tags: ["knowledge", "dados", "extracao", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-extractor-status-reconcile-20260929", "cl-real-knowledge-batch-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-01T22:14:00-03:00"
---

# Fechar revisão humana de resolução de entidades

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[03-materializacao-de-conhecimento-auditavel|P1 — Provar pipeline real de documento para conhecimento auditável]]

## Resultado esperado

Implementar/provar rota de revisar, confirmar ou rejeitar candidatos de identidade, preservar justificativa/auditoria e migrar produtores antigos que não usam o identificador estável.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Nome igual não efetua merge silencioso; reviewer pode aceitar/rejeitar e rastrear decisão/alias.
- [ ] IDs estáveis resolvem consultas e relations depois da revisão; produtores antigos migrados ou isolados com compatibilidade explícita.
- [ ] Operação é auditável e reversível segundo política.

## Descoberta em lote real — 2026-10-01 17:17 -03:00

- Primeira extração LLM real completada (03b) produziu 8 `entity_resolution_candidate` pendentes por ausência legítima de ID estável; 3 nomes de obra duplicados e 3 sujeitos genéricos. `entity_resolution.confirm/reject` existem como funções, mas não há rota HTTP de listagem/decisão, nem replay seguro do candidato rejeitado para claim após confirmação. Reexecutar LLM sem isso repetiria propostas. Critério de aceite da subtarefa permanece aberto; implementar fluxo revisável antes de promover fatos.

## Plano de revisão segura — 2026-10-01 22:14 -03:00

- Auditoria dos 8 candidatos reais: rejeições guardam `run_id`/`revision_id`/JSON; `entity_resolution_candidate` guarda documento/nome, mas **não referencia a rejeição**. `confirm()` cria/vincula entidade sem reprocessar claim. `find_claim()` depende de stable key; replay ingênuo criaria homônimo/duplicata. Não expor confirmação HTTP antes de corrigir isso.
- Implementar revisão por `knowledge_extraction_rejection.id`: lista admin paginada com run, documento/revisão, citação e contexto; decisão CAS pending→accepted(existing `entity_id` ou nova entidade distinta)/rejected, reviewer/justificativa obrigatórios, 409 concorrente. Revalidar quote literal e política da revisão salva. Replay **sem nova LLM**, por `entity_id` aprovado, mesma transação para decisão/evidence/record e idempotência única por rejeição. Objeto também ambíguo permanece pendente. Revogação preserva auditoria.
- `cc79dbd` adiantou dois gates: valida citação antes da proposta; proposta/rejeição atômicas. Ainda falta o vínculo, decisão/replay e rota. Status `in-progress`: gates iniciais implementados; decisão/replay ainda abertos, 03b segue `blocked`.
