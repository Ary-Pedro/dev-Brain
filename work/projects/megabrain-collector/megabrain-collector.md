---
pm-project: true
id: "3pm9jk24mtvrrmkl"
title: "megabrain-collector"
description: "API independente para pesquisa e coleta autorizada, armazenamento versionado com proveniência e consulta por consumidores como MegaBrain; também pretende materializar conhecimento temporal com entidades, claims, evidências, relações e freshness. Não cria roteiro nem vídeo."
color: "#7bd1bf"
icon: "lucide-shovel"
taskIds: ["collector-domains-e2e-20260923", "collector-api-e2e-postman-20260923", "collector-api-use-cases-20260924", "collector-operational-validation-20260924", "collector-crawl-approval-gate-20260924", "collector-knowledge-extraction-pipeline-20260924", "collector-source-gateway-20260924", "collector-artifact-extractor-20260924", "collector-quality-framework-20260924", "collector-discovery-gap-priority-20260924", "cl-runtime-data-release-20260929", "cl-api-contract-integration-20260929", "cl-knowledge-pipeline-20260929", "cl-data-quality-20260929", "cl-discovery-coverage-20260929", "cl-idempotency-freshness-20260929", "cl-architecture-code-performance-20260929", "cl-observability-slo-20260929", "cl-security-retention-20260929", "cl-optional-projections-p9-20260929", "cl-local-dashboard-hardening-20260929"]
parent: "[[work/projects/MegaBrain/MegaBrain]]"
customFields: []
teamMembers: ["[[pedro cezar]]"]
savedViews: []
createdAt: "2026-09-10T16:56:27.909Z"
updatedAt: "2026-09-29T14:05:00-03:00"
---

# lucide-shovel megabrain-collector

Métricas para radar, vai fazer raspagem em varias origem, para recolher informações/ideias/valores reais e atualizados.

## Tasks
- [x] [[paginar-domínios-e-validar-contratos-da-api|Paginar domínios e validar contratos da API]]
- [x] [[auditar-api-ponta-a-ponta-e-atualizar-postman|Auditar API ponta a ponta e atualizar Postman]]
- [x] [[documentar-casos-de-uso-da-api|Documentar casos de uso da API]]
- [x] [[validar-limites-operacionais-e-exportar-diagnóstico|Validar limites operacionais e exportar diagnóstico]]
- [x] [[bloco-a-crawl-obedece-gate-de-aprovacao|Bloco A — crawl obedece gate de aprovação e detecta MIME real]]
- [x] [[bloco-b-pipeline-coleta-para-conhecimento|Bloco B — pipeline automático documento → claim/evidência]]
- [x] [[bloco-c-source-gateway|Bloco C — SourceGateway (HN/Wikipedia como implementações do contrato)]]
- [x] [[bloco-d-artifact-extractor|Bloco D — Artifact/Extractor (acesso ≠ formato)]]
- [x] [[bloco-e-quality|Bloco E — Quality (qualidade como dado e controle de fluxo)]]
- [x] [[bloco-f-discovery|Bloco F — Discovery (priorizar ganho de conhecimento, não URLs)]]

## Escopo ideal

Collector é ferramenta viva para consulta de conteúdo categorizado e pesquisa/coleta autorizada de várias origens, além da base temporal de conhecimento auditável prometida no README/PLANEJAMENTO. É dono da busca, texto, proveniência, revisão e frescor; MegaBrain consome APIs e cria obra autoral. Collector não gera roteiro/vídeo nem deve ser limitado a histórias ou a um único site.

## Backlog arquitetural levantado em 2026-09-29

Os dez épicos novos complementam as tarefas concluídas listadas abaixo. `P1` inclui release/schema, evidência de runtime e fluxos reais; `P2` inclui cobertura, observabilidade e simplificação após medição. P9 é condicional: nenhum banco vetorial é requisito de produção até ganho medido. Relatórios de 24/09 e início de 29/09 são snapshots, não estado vivo atual. Correção segura nesta rodada: dashboard local endurecido e benchmark sintético inseguro removido; sem migration ou escrita em banco.

### Épicos novos

- [ ] [[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]] (10a desenho concluído; benchmark real, grafo/cache e go/no-go abertos).

- [ ] [[01-estado-runtime-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]
- [ ] [[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]
- [ ] [[03-materializacao-de-conhecimento-auditavel|P1 — Provar pipeline real de documento para conhecimento auditável]]
- [ ] [[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]
- [ ] [[05-discovery-cobertura-e-politica-de-origens|P2 — Ampliar cobertura com descoberta genérica e governada]]
- [ ] [[06-idempotencia-frescor-e-reavaliacao|P1/P2 — Fechar idempotência, retry e política de freshness]]
- [ ] [[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]
- [ ] [[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]
- [ ] [[09-seguranca-retencao-e-governanca-de-dados|P1/P2 — Fechar segurança, retenção e governança do acervo]]
