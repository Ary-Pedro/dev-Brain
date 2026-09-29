---
pm-project: true
id: "344gtwckmtvrno5c"
title: "MegaBrain"
description: "Estúdio de criação audiovisual: organiza ideias, referências consultadas pela API do Collector, projetos/universos e formatos; conduz roteiro, revisão humana, mídia, montagem e validação de MP4. Não coleta fontes, não trata referência como cânone e não publica automaticamente."
color: "#c78ea5"
icon: "lucide-brain-circuit"
taskIds: ["mb-provider-catalog-20260929", "mb-live-story-flow-20260929", "mb-script-quality-20260929", "mb-audiovisual-mp4-20260929", "mb-video-modes-20260929", "mb-reconciliation-and-legacy-20260929", "mb-reliability-quality-audit-20260929"]
customFields: []
teamMembers: ["[[pedro cezar]]"]
savedViews: []
createdAt: "2026-09-10T16:53:23.328Z"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# lucide-brain-circuit MegaBrain

Esse é mega brain, um estúdio de criação de conteúdo vai da coleta de ideias até criação do conteúdo: personagem, roteiro, vídeos.  Quando finalizado auxilia na publicação e coleta de métricas.

## Escopo ideal

- MegaBrain: criação autoral de ideias, histórias/projetos/universos, roteiros, revisão e produção audiovisual até MP4; publicação/métricas ficam para etapa posterior.
- Source Collector: API independente de consulta/pesquisa/coleta e acervo categorizado com proveniência. MegaBrain não faz scraping nem copia as fontes para seu próprio acervo.
- Formatos de notícia, vlog e coletânea visual terão contratos próprios; `/historias` continua narrativa original até implementação separada.

## Backlog arquitetural levantado em 2026-09-29

Prioridade dos épicos; subtasks e aceite estão nos arquivos da pasta `_tasks/` desta pasta. P1 representa caminho crítico para uma entrega real; P2 representa expansão/correção não bloqueante da narrativa atual. Nenhuma edição foi feita no repositório do produto nesta rodada.


### Épicos novos

- [ ] [[01-catalogo-provedores-e-configuracao|P1 — Catálogo e configuração clara de provedores por modalidade]]
- [ ] [[02-fluxo-real-collector-ate-sinopse|P1 — Fechar integração real Collector → história e enriquecimento]]
- [ ] [[03-roteiro-completo-e-qualidade-editorial|P1 — Garantir roteiro completo, campo a campo, com aprovação humana]]
- [ ] [[04-producao-audiovisual-ate-mp4|P1 — Fechar produção audiovisual real até MP4 validado]]
- [ ] [[05-modos-proprios-noticias-vlogs-coletaneas|P2 — Criar modos de vídeo próprios, sem herdar regras de ficção]]
- [ ] [[06-reconciliacao-global-e-renders-legados|P2 — Reconciliar histórias paginadas e proteger artefatos legados]]
- [ ] [[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]
