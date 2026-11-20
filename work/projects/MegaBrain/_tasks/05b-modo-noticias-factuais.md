---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[05-modos-proprios-noticias-vlogs-coletaneas|P2 — Criar modos de vídeo próprios, sem herdar regras de ficção]]"
id: mb-news-mode-20260929
title: Projetar modo de notícias factuais
type: subtask
status: done
priority: medium
start: 2026-10-02
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - formatos
  - produto
  - ux
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[05a-modelar-modos-e-subtopicos-de-projeto|Modelar modos e subtópicos de projeto]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T06:50:00-03:00
---

# Projetar modo de notícias factuais

Project: [[MegaBrain|MegaBrain]]
Parent: [[05-modos-proprios-noticias-vlogs-coletaneas|P2 — Criar modos de vídeo próprios, sem herdar regras de ficção]]

## Resultado esperado

Definir formato factual com alegações ligadas a evidência atual do Collector, data/frescor, revisão editorial e sem personagem/universo fictício.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Alegação exibida é rastreável a material revisado, com timestamp e lacunas explícitas.
- [x] Modo sinaliza notícia desatualizada, fontes divergentes e alegação sem suporte antes do roteiro.
- [x] Geração não inventa fatos para cobrir lacunas e aprovação humana é obrigatória.

## Entrega — 2026-10-02

Especificação em `docs/factual-news-mode.md`, linkada no README e em `content-mode-contracts.md`.

- Fluxo inclui briefing, consulta Collector, revisão de evidência, mapa de alegações, fila de lacunas, redação, gate factual, aprovação humana e produção.
- Cada afirmação do vídeo exige vínculo claim→evidence→document/revision/locator, status editorial e timestamps separados. `published_at` ausente, frescor desconhecido, conflito ou evidence inativa não podem ser promovidos a `supported`.
- Pedido de pesquisa continua na API Collector. `/v2/knowledge/query` é leitura determinística do que já existe, sem web/modelo; MegaBrain não raspa diretamente e não injeta material narrativo como evidência factual.
- Gap atual documentado: validar/implementar endpoint de preview read-only no Collector para editor inspecionar trecho/origem da revisão ligada. A resposta de knowledge expõe referências/citações, não deve ser presumida como conteúdo suficiente para revisão integral.
- Evidência operacional relacionada: relatório Collector `04c` de 2026-10-02 00:53 -03:00 encontrou 4 claims ativos/4 evidências, zero eventos/observações/avaliações; `published_at` conhecido em 28/3145 documentos. Os quatro claims sem stale no gate interno de 30 dias não comprovam atualidade de notícia. Dados narrativos (12 itens na categoria notícia do acervo narrativo) não são claims factuais nem prova de cobertura jornalística.

## Review

1. **Alegação rastreável com timestamp/lacunas — atendido na especificação.** Contrato registra claim/evidence/document/revision/locator e exige datas de publicação/coleta separadas; missing vira `unknown`.
2. **Stale, conflito e unsupported são sinalizados antes do roteiro — atendido na especificação.** Estados tipados e gates bloqueiam geração/aprovação; política editorial por recorte é requisito, sem usar threshold técnico como garantia.
3. **Sem preencher fatos e aprovação humana obrigatória — atendido na especificação.** Sem claim/evidence revisável, caminho de saída é `blocked_for_evidence`; aprovação humana explícita invalida quando fontes/fatos mudam.

Validação: `git diff --check`, links locais conferidos e contrato comparado ao Collector `docs/megabrain-integration.md`/rotas `/v2/knowledge/query` e `/v2/knowledge/search`. Nenhuma chamada de geração, coleta externa ou mutação no banco. Esta tarefa fecha **projeto do modo**, não sua implementação: modo factual ainda não está disponível e depende de preview de evidência no Collector, API/UI/gates e smoke de produção real.
