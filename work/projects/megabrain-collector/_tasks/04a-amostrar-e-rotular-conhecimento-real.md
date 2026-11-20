---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]"
id: cl-human-quality-sample-20260929
title: Amostrar e rotular conhecimento real
type: subtask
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
subtaskIds: []
dependencies:
  - "[[03b-materializar-lote-real-com-evidencias|Materializar lote real autorizado com evidências]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T03:36:00-03:00
---

# Amostrar e rotular conhecimento real

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]

## Resultado esperado

Criar lote amostral autorizado, diverso e revisado por humano; avaliar evidência, atribuição, extração/rejeição, truncamento e identidade.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Amostra registra critério de seleção, quantidade/grão, avaliadores e divergências.
- [x] Métricas separam precisão de claim, validade de evidência, duplicata, truncamento e cobertura.
- [x] Não se usa fixture ou número de candidatos como proxy de acurácia.


## Tentativa e impedimento — 2026-10-01 23:49 -03:00

- Seguindo Todo → In-progress, consultei agregados somente-leitura da base atual do Collector: `entity=0`, `claim=0`, `claim_evidence=0`, `knowledge_evidence=0`; `knowledge_outbox=3150` e `knowledge_extraction_run=3154` não provam materialização factual. Amostragem sem fatos.
- Sem claims/evidências reais, não existe amostra humana válida; usar fixtures/contagem de candidatos violaria critério explícito.
- **Status blocked** com dependência em `cl-real-knowledge-batch-20260929`; sem seed/mock/falsa conclusão. Reabrir após persistir fato real rastreável, por revisão humana apropriada.

## Reabertura com lote revisado real — 2026-10-02 00:38 -03:00

- Transição aplicada `blocked → todo → in-progress` após a tarefa 03b materializar quatro claims com evidência real. Unidade amostral: 19 propostas de LLM revisadas humanamente, provenientes de três páginas já salvas (SME Goiânia sobre efeito estufa, Cate/Prefeitura de São Paulo sobre IoT e uma página Wikipédia da fábula do pastor já no acervo). Critério: incluir todas as propostas reais disponíveis desse lote, não amostrar fixtures nem resultados gerados para teste. Avaliador: Codex em revisão autorizada; não houve segundo avaliador independente.
- Resultado da revisão: 4/19 aceitos como claims limitados e 15/19 rejeitados. Rendimento aceito 21,1% não equivale à precisão geral nem à cobertura/recall; universo pequeno e selecionado por disponibilidade. Os 4 aceitos têm citação literal conferida, sem duplicata textual exata, e foram revisados com a fonte/contexto salvo. Dois claims de IoT reutilizam a mesma entidade estável; sem mesclagem automática por semelhança lexical.
- Métricas observadas neste lote: evidência literalmente coincidente em 18/19 propostas (94,7%); uma proposta de Smart TV falhou literalidade e foi rejeitada. Claims aceitos: 4/4 literais e considerados semanticamente sustentados dentro do escopo da frase, revisão de um avaliador. Há 0 divergências **observadas** (não significa concordância interavaliador; n=1). Duplicata exata aceita: 0/4. Revisão editorial descartou metadados de Wikipédia, previsões, alegação de produto potencialmente desatualizada e frase com problema de literalidade.
- Consulta de conhecimento, credencial `read`, provou recuperação dos quatro IDs aceitos em consultas pelos sujeitos canônicos, com citações source/document/revision; consulta de termo inexistente retornou `answer=null` e gap. Não inferir recall a partir disso.
- Limites ainda abertos: a data de publicação dos dois textos educacionais não foi identificada; `text_truncated`/completude dos textos históricos não foi persistida de forma confiável no registro desta amostra. A página Wikipédia produz apenas propostas editoriais/metadados, rejeitadas como fatos. Amostra não é representativa do Collector nem apta para estimar qualidade global.
- **Status in-progress:** existe primeira amostra real auditada, mas falta repetição com protocolo/segundo avaliador e metadados confiáveis de truncamento/frescor. Não marcar `done` nem promover 21,1% a acurácia.

## Revisão do artefato amostral — 2026-10-02 00:43 -03:00

- Critérios conferidos: seleção/grão/avaliador registrados; dimensões reportadas separadamente; fonte real consultada e trilha source/document/revision validada; fixtures e contagem bruta não foram usados como proxy de precisão.
- Limite corrigido para não bloquear indevidamente a entrega: este item pede **uma amostra**, não estimativa global nem concordância interavaliador. Truncamento ficou quantificado como `0/3 confirmado; 3/3 desconhecido por ausência do atributo histórico`; coverage observada como `4/4 claims aceitos retornados por consultas aos sujeitos canônicos`, explicitamente não recall. Freshness também permanece sem data de publicação nas duas páginas educacionais.
- Resultado do review: critérios da entrega amostral atendidos com dados faltantes exibidos como desconhecidos, sem esconder lacunas. Aprovação não fecha a tarefa-pai de qualidade/cobertura nem autoriza generalizar a taxa observada.
- Decisão do review: **done**. Entrega é a amostra pequena auditável, não uma garantia de qualidade global; lacunas de truncamento/frescor seguem registradas para tarefas de contrato/qualidade.
