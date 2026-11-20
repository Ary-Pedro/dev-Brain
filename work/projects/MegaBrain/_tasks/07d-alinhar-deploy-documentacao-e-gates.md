---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]"
id: mb-runtime-docs-release-20260929
title: Alinhar deploy, documentação e gates de release
type: subtask
status: done
priority: medium
start: 2026-10-02T11:30:00-03:00
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - arquitetura
  - performance
  - confiabilidade
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[02a-validar-fronteira-das-apis-em-runtime|Validar fronteira das APIs em runtime]]"
  - "[[01b-configurar-provedor-no-painel|Simplificar configuração de provedor no painel]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T11:42:00-03:00
---

# Alinhar deploy, documentação e gates de release

Project: [[MegaBrain|MegaBrain]]
Parent: [[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]

## Resultado esperado

Revisar README/PLANEJAMENTO/OpenAPI/fluxo Studio com foco em ações disponíveis, provedor e custo; integrar smoke test de Compose incluindo a rede Collector.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Guia de operação inicia/valida os serviços certos e detecta migration, rede e API cruzada.
- [x] Cada afirmação de capability marca runtime comprovado, apenas configurado, planejado ou indisponível.
- [x] Documentação remove entry OmniRoute e diferencia composição local de geração automática.


## Execução e validação — 2026-10-02

- Dependências verificadas: smoke de integração `02a` e configuração do painel `01b` estão `done`.
- README e Makefile documentam inicialização (`make start`, `make studio`), gates de migration/health e `make smoke-integration`; README deixa claro `RADAR_COLLECTOR_URL` alcançável de dentro do container e credencial somente server-side.
- README distingue comportamento runtime disponível (`/historias` narrativa short_45s, `/radar` somente leitura, composição local a partir de assets) dos formatos de notícias/vlog/coletânea planejados. Texto consultado não promete OmniRoute nem geração audiovisual automática.
- Validação funcional real: `make smoke-integration` obteve catálogo Collector via API MegaBrain: **3 categorias, truncated=false**. `make docs-check` aprovado. Studio `npm audit`: **0 vulnerabilidades**; `npm run typecheck` passou.
- Há uma instrução `npm audit` genérica sem lockfile na raiz que não se aplica; auditoria executada no pacote correto `apps/studio` e aprovada. Nenhum arquivo de runtime/segredo alterado.


## Review final — 2026-10-02

Aprovado: smoke integração, checker documental e verificações do Studio passaram; escopo/requisitos distinguem runtime atual de modos planejados. Status `done`.
