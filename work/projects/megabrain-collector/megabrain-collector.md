---
pm-project: true
id: 3pm9jk24mtvrrmkl
title: megabrain-collector
description: API independente para pesquisa e coleta autorizada, armazenamento versionado com proveniência e consulta por consumidores como MegaBrain; também pretende materializar conhecimento temporal com entidades, claims, evidências, relações e freshness. Não cria roteiro nem vídeo.
color: "#7bd1bf"
icon: lucide-shovel
taskIds:
  - "[[paginar-domínios-e-validar-contratos-da-api|Paginar domínios e validar contratos da API]]"
  - "[[auditar-api-ponta-a-ponta-e-atualizar-postman|Auditar API ponta a ponta e atualizar Postman]]"
  - "[[documentar-casos-de-uso-da-api|Documentar casos de uso da API]]"
  - "[[validar-limites-operacionais-e-exportar-diagnóstico|Validar limites operacionais e exportar diagnóstico]]"
  - "[[bloco-a-crawl-obedece-gate-de-aprovacao|Bloco A — crawl obedece gate de aprovação e detecta MIME real]]"
  - "[[bloco-b-pipeline-coleta-para-conhecimento|Bloco B — pipeline automático documento → claim/evidência]]"
  - "[[bloco-c-source-gateway|Bloco C — SourceGateway (HN/Wikipedia como implementações do contrato)]]"
  - "[[bloco-d-artifact-extractor|Bloco D — Artifact/Extractor (acesso ≠ formato)]]"
  - "[[bloco-e-quality|Bloco E — Quality (ExtractionQuality como parte do dado e do controle de fluxo)]]"
  - "[[bloco-f-discovery|Bloco F — Discovery (parar de maximizar URLs, priorizar ganho de conhecimento)]]"
  - "[[p1-—-restabelecer-evidência-de-runtime,-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]"
  - "[[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]"
  - "[[p1-—-provar-pipeline-real-de-documento-para-conhecimento-aud|P1 — Provar pipeline real de documento para conhecimento auditável]]"
  - "[[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]"
  - "[[05-discovery-cobertura-e-politica-de-origens|P2 — Ampliar cobertura com descoberta genérica e governada]]"
  - "[[06-idempotencia-frescor-e-reavaliacao|P1/P2 — Fechar idempotência, retry e política de freshness]]"
  - "[[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]"
  - "[[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]"
  - "[[09-seguranca-retencao-e-governanca-de-dados|P1/P2 — Fechar segurança, retenção e governança do acervo]]"
  - "[[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]]"
  - "[[08d-dashboard-local-seguro-e-responsivo|Endurecer UX e segurança do dashboard local]]"
  - "[[work/projects/megabrain-collector/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
parent: "[[work/projects/MegaBrain/MegaBrain]]"
customFields: []
teamMembers:
  - "[[pedro cezar]]"
savedViews: []
createdAt: 2026-09-10T16:56:27.909Z
updatedAt: 2026-10-02T09:15:00-03:00
---

# lucide-shovel megabrain-collector

API independente para pesquisa e coleta autorizada, armazenamento versionado com proveniência e consulta por consumidores como MegaBrain; também pretende materializar conhecimento temporal com entidades, claims, evidências, relações e freshness. Não cria roteiro nem vídeo.

## Tasks
- [x] [[paginar-domínios-e-validar-contratos-da-api|Paginar domínios e validar contratos da API]]
- [x] [[auditar-api-ponta-a-ponta-e-atualizar-postman|Auditar API ponta a ponta e atualizar Postman]]
- [x] [[documentar-casos-de-uso-da-api|Documentar casos de uso da API]]
- [x] [[validar-limites-operacionais-e-exportar-diagnóstico|Validar limites operacionais e exportar diagnóstico]]
- [x] [[bloco-a-crawl-obedece-gate-de-aprovacao|Bloco A — crawl obedece gate de aprovação e detecta MIME real]]
- [x] [[bloco-b-pipeline-coleta-para-conhecimento|Bloco B — pipeline automático documento → claim/evidência]]
- [x] [[bloco-c-source-gateway|Bloco C — SourceGateway (HN/Wikipedia como implementações do contrato)]]
- [x] [[bloco-d-artifact-extractor|Bloco D — Artifact/Extractor (acesso ≠ formato)]]
- [x] [[bloco-e-quality|Bloco E — Quality (ExtractionQuality como parte do dado e do controle de fluxo)]]
- [x] [[bloco-f-discovery|Bloco F — Discovery (parar de maximizar URLs, priorizar ganho de conhecimento)]]
- [ ] [[p1-—-restabelecer-evidência-de-runtime,-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]
- [ ] [[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]
- [ ] [[p1-—-provar-pipeline-real-de-documento-para-conhecimento-aud|P1 — Provar pipeline real de documento para conhecimento auditável]]
- [ ] [[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]
- [ ] [[05-discovery-cobertura-e-politica-de-origens|P2 — Ampliar cobertura com descoberta genérica e governada]]
- [ ] [[06-idempotencia-frescor-e-reavaliacao|P1/P2 — Fechar idempotência, retry e política de freshness]]
- [ ] [[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]
- [ ] [[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]
- [ ] [[09-seguranca-retencao-e-governanca-de-dados|P1/P2 — Fechar segurança, retenção e governança do acervo]]
- [ ] [[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]]
- [x] [[08d-dashboard-local-seguro-e-responsivo|Endurecer UX e segurança do dashboard local]]
- [ ] [[11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes]]
