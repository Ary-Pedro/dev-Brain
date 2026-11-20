---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: cl-data-quality-20260929
title: P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real
type: task
status: done
priority: high
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - quality
  - data
  - freshness
  - backlog-2026-09-29
subtaskIds:
  - "[[04a-amostrar-e-rotular-conhecimento-real|Amostrar e rotular conhecimento real]]"
  - "[[04b-definir-limiares-de-qualidade-e-cobertura|Definir limiares de qualidade e cobertura]]"
  - "[[04c-relatorio-operacional-de-qualidade|Produzir relatório operacional de qualidade do acervo]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T03:37:00-03:00
---

# P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real

Project: [[megabrain-collector|megabrain-collector]]

## Resultado esperado

Transformar “muitos candidatos/URLs” em evidência de conhecimento confiável: medir amostra humana, suporte literal, duplicidade, cobertura, frescor e lacunas com dados reais. Segmentar por origem/categoria somente dentro do mesmo grão e quando o atributo existe; não inferir relação entre pesquisa narrativa e knowledge journal.


## Critérios de aceite

- [x] Amostra humana real documenta suporte literal/semântico, duplicata, truncamento, cobertura e limites de generalização.
- [x] Limiares têm unidade, fonte, janela, responsável e resposta fail-closed; lacunas e freshness estão definidos sem declarar frescor como verdade.
- [x] Snapshot operacional atual, read-only, separa materiais de pesquisa, journal/outbox, candidatos, claims e fontes; categoria/origem segmentadas por atributos nativos e ausências como unknown.
- [x] Não há join nem inferência entre referências narrativas e claims factuais sem relação explícita de domínio.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Subtasks

- [x] [[04a-amostrar-e-rotular-conhecimento-real|Amostrar e rotular conhecimento real]]
- [x] [[04b-definir-limiares-de-qualidade-e-cobertura|Definir limiares de qualidade e cobertura]]
- [x] [[04c-relatorio-operacional-de-qualidade|Produzir relatório operacional de qualidade do acervo]]

## Consolidação das subtarefas — 2026-10-02 00:54 -03:00

- Concluídas após review individual: 04a (lote real 19 propostas/4 claims aceitos/15 rejeitados; métricas e limites de inferência), 04b (limiares por unidade, fonte, janela, dono e ação) e 04c (snapshot read-only real, status/grãos separados, frescor/truncamento desconhecidos identificados).
- Review de grupo iniciado. O conjunto entrega uma linha de base útil e não confunde pesquisa salva, outbox completa e claims aceitos.
- Gap de critério do pai: alvo original pede cobertura/qualidade/frescor por categoria e origem. 04c traz contagem por categoria para pesquisa, mas frescor de publicação apenas global no journal e truncamento apenas agregado; a categoria e host não estão vinculados aos knowledge claims do lote. Sem dado relacional canônico, não dá para atribuir a qualidade dos quatro claims por categoria/origem. Esse vínculo precisa ser medido/registrado sem inferir categoria pelo texto/URL.
- Não concluir o pai apenas porque as três subtarefas de snapshot/política/amostra estão feitas. Próximo trabalho: definir e implementar associação de proveniência `document_id/revision_id → material/category/source` para relatório segmentado, e recarregar com leitura real; então fazer review final do grupo.

### Resultado do review de grupo — 2026-10-02 00:54 -03:00

- Gate reprovado para `done` por segmentação ausente: não há ligação persistida entre conhecimento revisado e categoria/origem de pesquisa. Relatório confirma a lacuna, mas não mede qualidade/frescor por esses grupos.
- Status voltou de `in-review` para `in-progress`, conforme o fluxo. As subtarefas 04a/04b/04c ficam `done`; o próximo passo é tarefa de proveniência/relatório, sem alterar contagens artificiais nem inferir classificação.


## Revisão arquitetural e snapshot segmentado — 2026-10-02 03:34 -03:00

- Ao retomar a lacuna descrita às 00:54, auditei o fluxo e o contrato: `research_materials`/API narrativa são acervo de referência consultado pelo MegaBrain; journal + claims/evidências são outro bounded context. O contrato documenta explicitamente que texto-fonte é referencial, não entra no acervo autoral, e Collector não publica esse material no change feed/outbox (`docs/megabrain-integration.md`, seções pesquisa/resolver/fontes).
- Corrijo a decisão anterior de exigir `document_id/revision_id → material/category`: não existe relação de domínio entre os dois tipos de material no desenho. Persistir uma FK ou aproximar por URL/texto criaria falsa proveniência, exatamente o que os critérios vedam. Relatórios preservam grãos separados e mostram ausência de associação como desconhecida.
- Snapshot atual foi segmentado por categoria/provider/host e truncamento; factual knowledge foi reportado por source explícita do journal. Detalhes/contagens e filtros no 04c.
- Critério de conclusão deste grupo: amostra humana válida, limiares e relatório operacional reais com frescor/completude unknown explícitos; segmentação feita somente quando há atributo nativo, sem cross-join artificial. Essa leitura respeita o desenho descrito no README e no contrato.
- Pronto para revisão de grupo; nenhum código ou conteúdo de fonte alterado.


## Revisão de grupo — 2026-10-02 03:36 -03:00

- Revistos artefatos 04a/04b/04c, critérios e snapshot live. 04a não estima precisão global; 04b separa políticas definidas de gates runtime ainda futuros; 04c distingue dados de pesquisa, journal/outbox e facts aceitos.
- Recalculado snapshot segmentado: 2+3+7=12 materiais disponíveis; flags `false=8`, `true=1`, `unknown=3` somam 12. Claims ativos=4 com 4 evidências; fonte nativa é `web`, sem categoria linkada.
- Revisada fronteira nos contratos e no código: pesquisa narrativa retorna referências para seleção editorial; conhecimento factual vem do journal. Não criar relação entre esses domínios evita proveniência falsa e mantém privacidade/ownership corretos.
- Critérios do grupo atendidos com limitações explícitas. Dados desconhecidos permanecem unknown; não há inferência de atualidade editorial, recall ou conversão entre materiais e claims. Nenhum finding de código pendente no escopo.
- Grupo aprovado em `in-review`; conferência final de frontmatter, subtarefas e relatório antes de `done`.


## Gate final — 2026-10-02 03:37 -03:00

- Double-check: status `done`, progresso 100; 04a/04b/04c marcadas `done`, critérios aprovados e links presentes. A evidência operacional mais recente é read-only e as contagens reconciliam.
- Encerrado sem cruzar grãos nem mascarar unknown.
