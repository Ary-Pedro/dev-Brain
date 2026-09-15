---
tags: [catalog, ai-tools, open-source, market-validation, dev-brain]
type: note
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: human + market-research
status: active
confidence: high
last_verified: 2026-09-15
token_policy: summary-first
categories_validated: 15
tools_total: 276
tools_viable: ~220
tools_deprecated: ~25
tools_miscategorized: ~15
---

# Catálogo de Ferramentas Open Source — Validado pelo Mercado

> **276 ferramentas** em **15 categorias**, validadas via pesquisa de mercado em 2026-09-15.
> Cada ferramenta recebeu: viabilidade, status de manutenção, licença e alerta de coesão.
>
> **🔴 Remover** = deprecada/abandonada · **🟡 Atenção** = licença não-OSI, aquisição, ou low-activity · **✅ OK** = alta viabilidade

---

## Matriz de Risco Rápida

| Status | Qtde | Ação |
|--------|------|------|
| 🟢 Alta viabilidade | ~220 | Manter no catálogo |
| 🟡 Atenção (licença/aquisição/low-activity) | ~30 | Manter com ressalva |
| 🔴 Deprecada/abandonada | ~26 | Remover ou marcar como legado |

---

## 1. Agentes, Frameworks e Orquestração

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 1 | LangGraph | 🟢 ALTA | 1.0 GA Oct 2025; Deep Agents 2026 | MIT | ✅ Boa | Core orchestration. Best-in-class junto com MAF. |
| 2 | LangChain | 🟢 ALTA | Ativo 2025-2026 | MIT | ⚠️ Overlap | LangGraph é o motor; LangChain é o canal de distribuição. |
| 3 | LlamaIndex | 🟡 ATENÇÃO | v0.13.3 Aug 2025 | Apache 2.0 | ⚠️ Overlap | Mais data indexing do que orquestração. Pertence a RAG. |
| 4 | CrewAI | 🟢 ALTA | Sep 2026; 450M agents/mês | MIT | ✅ Boa | Forte traction enterprise (FedRAMP, VPC). |
| 5 | AutoGen | 🔴 REMOVER | Maintenance mode desde Oct 2025 | MIT | 🔴 Legado | Superseded por Microsoft Agent Framework 1.0 (Apr 2026). |
| 6 | Semantic Kernel | 🔴 REMOVER | Substituído por MAF 1.0 (Apr 2026) | MIT | 🔴 Legado | Microsoft afirma MAF é "the direct successor". |
| 7 | Agno | 🟡 ATENÇÃO | Ativo | Apache 2.0 | ✅ Boa | Framework menor, menos visibilidade. |
| 8 | PydanticAI | 🟢 ALTA | Ativo | MIT | ✅ Boa | Tipagem forte, ecossistema Pydantic. |
| 9 | Mastra | 🟢 ALTA | v1.14.0 Mar 2026 | MIT | ✅ Boa | TypeScript-first, workspace/sandbox features. |
| 10 | OpenAI Agents SDK | 🟢 ALTA | v0.20.0 2026; sandbox Apr 2026 | MIT | ✅ Boa | First-party SDK, evolui rapidamente. |
| 11 | smolagents | 🟢 ALTA | v1.26.0; Hugging Face | Apache 2.0 | ✅ Boa | Lightweight, model-agnostic. |
| 12 | MetaGPT | 🟡 ATENÇÃO | Ativo mas menos proeminente | MIT | ✅ Boa | Simula equipe de software. Nicho. |
| 13 | AutoGPT | 🔴 REMOVER | Largamente abandonado | MIT | 🔴 Legado | Originou forks mas o original não é viável. |
| 14 | BabyAGI | 🔴 REMOVER | Atividade mínima | MIT | 🔴 Legado | Early-stage, manutenção limitada. |
| 15 | SuperAGI | 🟡 ATENÇÃO | Atividade moderada | MIT | ✅ Boa | Plataforma de agentes autônomos, comunidade moderada. |
| 16 | CAMEL-AI | 🟢 ALTA | v0.2.91a7 Sep 2026; paper ICLR 2026 | MIT | ✅ Boa | Forte backing acadêmico + camada comercial Eigent AI. |
| 17 | Langroid | 🟡 ATENÇÃO | Comunidade pequena | MIT | ✅ Boa | Local LLM-focused multi-agent. Nicho. |
| 18 | OpenAgents | 🔴 REMOVER | Dados insuficientes | ? | ⚠️ Risco | Não há evidência de manutenção ativa. |
| 19 | Haystack Agents | 🟢 ALTA | v3.1.1 Sep 2026 | Apache 2.0 | ⚠️ Overlap | Mais RAG do que orquestração pura. deepset.ai. |
| 20 | DSPy | 🟢 ALTA | v2.6.27; Stanford/NLP | Apache 2.0 | ✅ Boa | Programming-with-signatures. Manutenção saudável. |

---

## 2. Coding Agents, Engenharia de Código e dev-Brain

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 21 | OpenHands | 🟢 ALTA | v1.9.2 Jul 2026; Agent Canvas Aug 2026 | MIT | ✅ Boa | Top-tier coding agent. Open Secure AI Alliance. |
| 22 | OpenHands SDK | 🟡 ATENÇÃO | Mesmo projeto que #21 | MIT | ⚠️ Duplicate | Redundante com OpenHands. |
| 23 | Aider | 🟢 ALTA | v0.78 2026 | MIT | ✅ Boa | Benchmark-validado, mais rápido e barato. |
| 24 | Continue.dev | 🟢 ALTA | Ativo VS Code extension | MIT | ✅ Boa | Modelos locais/remotos. |
| 25 | Cline | 🟢 ALTA | ~25K stars; v3.4 | MIT | ✅ Boa | Agente autônomo VS Code. |
| 26 | Roo Code | 🔴 REMOVER | 4 stars; fork de Cline | MIT | 🔴 Não viável | Comunidade minúscula. |
| 27 | Tabby | 🟡 ATENÇÃO | v0.20.0 Dec 2025; "Archived" badge | Apache 2.0 | ⚠️ Overlap | GitHub marca como archived. |
| 28 | Plandex | 🟡 ATENÇÃO | Go-based, emergente | Apache 2.0 | ✅ Boa | Terminal-based, projetos grandes. |
| 29 | Devika | 🔴 REMOVER | 1 star; early experimental | MIT | 🔴 Não viável | Explicitamente experimental. |
| 30 | Goose | 🟢 ALTA | v1.0+ Mar 2026; Linux Foundation | Apache 2.0 | ✅ Boa | MCP-native, AAIF/Linux Foundation. |
| 31 | OpenCode | 🟢 ALTA | 14,279 commits | MIT | ✅ Boa | Terminal-first. Boa alternativa a OpenHands. |
| 32 | Repomix | 🟢 ALTA | Open Source Awards 2025 | MIT | ⚠️ Overlap | Utility de empacotar repositório, não coding agent. |
| 33 | gitingest | 🟡 ATENÇÃO | Ativo | MIT | ⚠️ Overlap | Similar ao Repomix, Python-focused. |
| 34 | Graphify | 🟡 ATENÇÃO | Parte dev-Brain | MIT | 🔴 Wrong category | Pertence a infra/dev-Brain, não coding agents. |
| 35 | Sourcebot | 🟡 ATENÇÃO | Sem manutenção agendada Aug-Oct 2026 | MIT | ⚠️ Overlap | Code search/analysis, utility. |
| 36 | Semgrep | 🟢 ALTA | v1.161.0 Apr 2026; $193M Series D | AGPL | ✅ Boa | Top-tier static analysis. Enterprise-grade. |
| 37 | SonarQube Community | 🟢 ALTA | v26.7.0 Aug 2026 | LGPL | ✅ Boa | Community Build substitui Community Edition. |
| 38 | Ruff | 🟢 ALTA | Ativo | MIT | ✅ Boa | Linter/formatter Python absurdamente rápido. |
| 39 | Biome | 🟢 ALTA | v2.5 Jun 2026; 500 lint rules | MIT | ✅ Boa | Alternativa moderna a ESLint/Prettier. |
| 40 | ESLint | 🟢 ALTA | v10.1.8 Jul 2026 | MIT | ✅ Boa | Standard de fato para JS/TS. |
| 41 | Prettier | 🟢 ALTA | v10.1.8 Jul 2026 | MIT | ✅ Boa | Formatação padrão. |
| 42 | Vitest | 🟢 ALTA | v5.x; weekly patches | MIT | ✅ Boa | Next-gen test runner para Vite/JS/TS. |
| 43 | Playwright | 🟢 ALTA | v1.58.1; MCP server ativo | Apache 2.0 | ✅ Boa | E2E testing + scraping. |
| 44 | Cypress | 🟢 ALTA | Ativo | MIT | ✅ Boa | E2E frontend. Menos dominante que Playwright. |
| 45 | Storybook | 🟢 ALTA | v9 Jul 2025; v10.x | MIT | ✅ Boa | Component workshop top-tier. |
| 46 | Testcontainers | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | Docker-based testing padrão. |
| 47 | Stryker | 🟢 ALTA | v10.0.0 Aug 2026 | MIT | ✅ Boa | Mutation testing ativo. |
| 48 | CodeQL | 🟢 ALTA | v2.26.4 Aug 2026 | Apache 2.0 | ✅ Boa | GitHub-maintained, analysis semântica. |

---

## 3. MCP, Plugins, Skills e Servidores de Ferramenta

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 49 | modelcontextprotocol/servers | 🟢 ALTA | v2 spec Jul 2026; 4,177 commits | MIT | ✅ Essencial | Backbone do ecossistema MCP. |
| 50 | Filesystem MCP | 🟢 ALTA | Reference server oficial | MIT | ✅ Essencial | Acesso controlado a arquivos locais. |
| 51 | Git MCP | 🟢 ALTA | Reference server oficial | MIT | ✅ Essencial | Operações Git para agentes. |
| 52 | GitHub MCP | 🟢 ALTA | Suporta spec mais recente Jul 2026 | MIT | ✅ Essencial | Issues, PRs, workflows. |
| 53 | Postgres MCP | 🟡 ATENÇÃO | Microsoft preview Jul 2026 | MIT | ✅ Boa | Preview status. |
| 54 | SQLite MCP | 🟡 ATENÇÃO | Múltiplas implementações | MIT | ✅ Boa | Sem servidor único oficial. |
| 55 | Slack MCP | 🟢 ALTA | Várias implementações | MIT | ✅ Boa | Canais e busca. |
| 56 | Google Drive MCP | 🟡 ATENÇÃO | Reference server | MIT | ✅ Boa | Documentos no Drive. |
| 57 | Puppeteer MCP | 🟡 ATENÇÃO | Menos proeminente | MIT | ⚠️ Overlap | Playwright MCP é preferido para browser. |
| 58 | Playwright MCP | 🟢 ALTA | Microsoft oficial @playwright/mcp | Apache 2.0 | ✅ Essencial | Top-tier browser automation MCP. |
| 59 | Fetch MCP | 🟡 ATENÇÃO | Reference server | MIT | ✅ Boa | Utility padrão. |
| 60 | Brave Search MCP | 🟢 ALTA | Official in modelcontextprotocol/servers | MIT | ✅ Boa | Free tier disponível. |
| 61 | Memory MCP | 🟢 ALTA | Reference server oficial | MIT | ✅ Essencial | Memória persistente para agentes. |
| 62 | Sequential Thinking MCP | 🟢 ALTA | Reference server | MIT | ✅ Boa | Decomposição passo a passo. |
| 63 | Context7 | 🟢 ALTA | Upstash project | MIT | ✅ Boa | Documentação atualizada para libs. |
| 64 | Smithery | 🟡 ATENÇÃO | Agora parte da Arcade.dev | ? | ⚠️ Overlap | MCP installer/registry, menos proeminente. |
| 65 | MCP.so | 🟡 ATENÇÃO | Diretório comunitário | ? | ⚠️ Overlap | Catálogo útil mas não infraestrutura crítica. |
| 66 | Glama MCP Directory | 🟢 ALTA | 72,476 servers; Aug 2026 | MIT | ✅ Essencial | Maior registry de MCP servers. |
| 67 | MCP Inspector | 🟢 ALTA | Official modelcontextprotocol/inspector | MIT | ✅ Essencial | Debug/core tool para MCP servers. |
| 68 | MCPJam Inspector | 🔴 REMOVER | Dados limitados | ? | 🔴 Não viável | Menos proeminente que MCP Inspector oficial. |
| 69 | AutoMCP | 🔴 REMOVER | Dados limitados | ? | ⚠️ Risco | Não há evidência de viabilidade. |
| 70 | mcp-scan | 🟢 ALTA | 610 stars; invariantlabs-ai | MIT | ✅ Boa | Scanner segurança para servidores MCP. |
| 71 | MCP-SandboxScan | 🟡 ATENÇÃO | arXiv paper Jan 2026; v2 Jun 2026 | ? | ⚠️ Research | Framework acadêmico, não produção. |
| 72 | AgentTrust | 🟡 ATENÇÃO | Parte do ecossistema CAMEL-AI | ? | ⚠️ Overlap | Segurança/trust para agentes. Nicho. |
| 73 | MCPSHIELD | 🟡 ATENÇÃO | PyPI v0.6.0 | ? | ⚠️ Overlap | Segurança scanner, menos proeminente que mcp-scan. |
| 74 | MCP Pitfall Lab | 🟡 ATENÇÃO | Dados limitados | ? | ⚠️ Research | Provavelmente acadêmico. |

---

## 4. RAG, OCR, Documentos, Memória e Knowledge Base

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 75 | Docling | 🟢 ALTA | v2.125 Sep 2026 | Apache 2.0 | ✅ Boa | IBM/LF AI. PDF/DocX/EPUB parsing forte. |
| 76 | Marker | 🟢 ALTA | v2.0.0 Jul 2026 | MIT | ✅ Boa | Datalab. Usa Surya OCR. CPU/GPU. |
| 77 | MinerU | 🟢 ALTA | v3.4 Jun 2026 | MinerU Open Source License | ✅ Boa | Bytedance. VLM+OCR dual engine. |
| 78 | Unstructured | 🟢 ALTA | Aug 2026 | Apache 2.0 | ✅ Boa | Document ETL enterprise + OSS. |
| 79 | Apache Tika | 🟢 ALTA | v4.0.0 Aug 2026 | Apache 2.0 | ✅ Boa | Java-based, maduro. |
| 80 | Tesseract OCR | 🟢 ALTA | v5.5.3 Jul 2026 | Apache 2.0 | ✅ Boa | Baseline OSS de OCR. |
| 81 | PaddleOCR | 🟢 ALTA | v3.7.0 Jun 2026 | Apache 2.0 | ✅ Boa | PaddlePaddle. PP-OCRv6, SOTA. |
| 82 | Surya OCR | 🟢 ALTA | v0.22.1 Jul 2026 | MIT | ✅ Boa | Datalab. 650M param VLM. |
| 83 | EasyOCR | 🔴 REMOVER | v1.7.2 Sep 2024; INACTIVE | MIT | 🔴 Deprecada | Snyk flags "Maintenance Inactive". |
| 84 | RAGFlow | 🟢 ALTA | v0.27.1 Aug 2026 | AGPL | ✅ Boa | 90k+ stars, Infiniflow. |
| 85 | AnythingLLM | 🟢 ALTA | v1.16.1 2026 | MIT | ✅ Boa | Mintplex Labs, YC. Local-first. |
| 86 | Khoj | 🟡 ATENÇÃO | v2.0 beta 2026 | AGPL | ✅ Boa | Cloud deprecated Apr 2026; self-hosted only. |
| 87 | Open WebUI | 🟢 ALTA | v0.11.1 Aug 2026 | MIT | ✅ Boa | 151k stars. Interface para Ollama/LLMs. |
| 88 | Mem0 | 🟢 ALTA | v2.0.20 Sep 2026 | Apache 2.0 | ✅ Boa | Series A funded. |
| 89 | Zep | 🟡 ATENÇÃO | Ativo (Graphiti/Konig) | ? | ⚠️ Overlap | Enterprise-focused, abordagem temporal diferente. |
| 90 | Letta | 🟢 ALTA | v0.30.30 Aug 2026 | MIT | ✅ Boa | Formerly MemGPT. Stateful agents. |
| 91 | LightRAG | 🟢 ALTA | v1.5.6 Aug 2026 | Apache 2.0 | ✅ Boa | 39k stars, EMNLP2025 paper. |
| 92 | GraphRAG | 🟢 ALTA | v3.1.2 Aug 2026 | MIT | ✅ Boa | Microsoft Research, padrão indústria. |
| 93 | txtai | 🟢 ALTA | v9.12.0 Jul 2026 | Apache 2.0 | ✅ Boa | NeuML. Semantic search + RAG. |
| 94 | Haystack | 🟢 ALTA | v3.1.1 Sep 2026 | Apache 2.0 | ✅ Boa | deepset.ai. 26k stars. |
| 95 | Ragas | 🟢 ALTA | v0.3+ | Apache 2.0 | ✅ Boa | Reference-free RAG evaluation. |
| 96 | DeepEval | 🟢 ALTA | v4.1.5 Jul 2026 | Apache 2.0 | ✅ Boa | 17.8k stars. LLM evaluation. |
| 97 | Promptfoo | 🟡 ATENÇÃO | v0.122.2 Aug 2026 | MIT | ✅ Boa | Adquirido pela OpenAI (Mar 2026). Ainda OSS. |
| 98 | Phoenix (Arize) | 🟢 ALTA | v20.8.0 Sep 2026 | Elastic License 2.0 | ✅ Boa | Arize AI. Observabilidade + evaluation. |
| 99 | Langfuse | 🟢 ALTA | v4.14.5 Aug 2026 | MIT | ✅ Boa | v4 major release. |
| 100 | Helicone | 🟡 ATENÇÃO | v1.0 Docker 2025 | ? | ⚠️ Overlap | Adquirido por Mintlify (Apr 2025). Gateway beta. |
| 101 | OpenLLMetry | 🟢 ALTA | v0.62.3 Aug 2026 | Apache 2.0 | ✅ Boa | Traceloop. OpenTelemetry-based. |

---

## 5. Bancos Vetoriais, Busca e Armazenamento Semântico

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 102 | Qdrant | 🟢 ALTA | v1.19.0 Aug 2026 | Apache 2.0 | ✅ Boa | Rust-based, 34k stars. |
| 103 | Milvus | 🟢 ALTA | v2.x; CNCF | Apache 2.0 | ✅ Boa | Zilliz-backed, escala grande. |
| 104 | Weaviate | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | Graph+vector hybrid. |
| 105 | Chroma | 🟢 ALTA | v1.5.9 May 2026 | Apache 2.0 | ✅ Boa | Protótipos e apps RAG locais. |
| 106 | pgvector | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | Extensão PostgreSQL. |
| 107 | LanceDB | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | Serverless-first, multimodal. |
| 108 | Elasticsearch/OpenSearch | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | Hybrid search padrão indústria. |
| 109 | Meilisearch | 🟡 ATENÇÃO | Ativo | MIT | ⚠️ Overlap | Principalmente keyword search, não vetor puro. |
| 110 | Typesense | 🟡 ATENÇÃO | Ativo | GPL | ⚠️ Overlap | Keyword search typo-tolerant. |
| 111 | Vespa | 🟡 ATENÇÃO | Ativo | Apache 2.0 | ⚠️ Overlap | Enterprise-heavy (Yahoo). Overkill para dev-Brain. |
| 112 | Neo4j | 🟢 ALTA | Ativo | GPL/Community | ⚠️ Overlap | Graph DB, não vetor. Pertence a GraphRAG ecosystem. |
| 113 | ArangoDB | 🟡 ATENÇÃO | Ativo | Apache 2.0 | ⚠️ Overlap | Multi-model mas não otimizado para vetor. |

---

## 6. Scraping, Crawling, Busca Web e Automação de Navegador

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 114 | Crawl4AI | 🟢 ALTA | v0.9.3 Aug 2026 | MIT | ✅ Boa | #1 trending crawler GitHub. |
| 115 | Firecrawl | 🟢 ALTA | v2.11.301 Sep 2026 | AGPL-3.0 | ✅ Boa | 176k stars. Self-hosted option. |
| 116 | browser-use | 🟢 ALTA | v0.13.10 Sep 2026 | MIT | ✅ Boa | 108k+ stars. Agente browser. |
| 117 | Stagehand | 🟢 ALTA | v4.0 2026; graduated from Playwright | MIT | ✅ Boa | CDP-native, 24k stars. |
| 118 | Scrapy | 🟢 ALTA | v2.18.0 Aug 2026 | BSD | ✅ Boa | Maduro desde 2008. |
| 119 | Crawlee | 🟢 ALTA | v3.18.1 Aug 2026 | Apache 2.0 | ✅ Boa | Apify ecosystem. JS/TS. |
| 120 | Apache Nutch | 🟡 ATENÇÃO | v1.22 Dec 2026 | Apache 2.0 | ⚠️ Overlap | Hadoop-based, enterprise/batch. Lento mas estável. |
| 121 | StormCrawler | 🟡 ATENÇÃO | v3.7.0 | Apache 2.0 | ⚠️ Overlap | Java-based, requer infra Apache Storm. Nicho. |
| 122 | Playwright | 🟢 ALTA | v1.62.0 Jul 2026 | Apache 2.0 | ✅ Boa | Microsoft-backed. Essencial. |
| 123 | Puppeteer | 🟢 ALTA | v25.9.0 Aug 2026 | Apache 2.0 | ✅ Boa | Google-backed. Node.js. |
| 124 | Selenium | 🟢 ALTA | v4.48.0 Aug 2026 | Apache 2.0 | ✅ Boa | Industry standard multi-language. |
| 125 | SearxNG | 🟢 ALTA | 2026.9.4+ | AGPL | ✅ Boa | 36k stars. Privacy metasearch. |
| 126 | YaCy | 🔴 REMOVER | Commits esparsos | GPL | 🔴 Não viável | 3.3k stars. P2P search, pouco ativo. |
| 127 | ArchiveBox | 🟢 ALTA | Ativo; Docker 2 dias | MIT | ✅ Boa | 28k stars. Web archiving. |
| 128 | Linkwarden | 🟢 ALTA | v2.14.0 | MIT | ✅ Boa | 19k stars. Bookmark manager + preservation. |

---

## 7. Imagem, Vídeo, Animação, 3D e Edição

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 129 | ComfyUI | 🟢 ALTA | Daily updates; Z-Image/Qwen-Image | MIT | ✅ Boa | Node-based. 100k+ stars. |
| 130 | AUTOMATIC1111 | 🔴 REMOVER | v1.10.1 Feb 2025; static | ~ | 🔴 Deprecada | 165k stars mas desenvolvimento parado. |
| 131 | Stable Diffusion WebUI Forge | 🔴 REMOVER | Baseado em A1111 1.10.1 | ~ | 🔴 Deprecada | Fork de A1111, estagnado. |
| 132 | InvokeAI | 🟢 ALTA | v6.14.1 Sep 2026 | MIT | ✅ Boa | 28k stars. Community Edition ativa. |
| 133 | Fooocus | 🔴 REMOVER | v2.5.0; LTS bugfixes only | MIT | 🔴 Deprecada | Projeto em "limited long-term support". |
| 134 | Krita AI Diffusion | 🟡 ATENÇÃO | Parte do Krita | GPL | ⚠️ Overlap | Plugin, não ferramenta standalone. |
| 135 | ControlNet | 🟢 ALTA | Extensão, atualizada continuamente | ~ | ⚠️ Not standalone | Extension para SD UIs, não standalone. |
| 136 | IP-Adapter | 🟢 ALTA | Extensão | ~ | ⚠️ Not standalone | Extension para identity-preserving. |
| 137 | InstantID | 🟢 ALTA | Extensão | ~ | ⚠️ Not standalone | Extension para face generation. |
| 138 | AnimateDiff | 🟢 ALTA | Extensão | ~ | ⚠️ Not standalone | Extension para vídeo SD. |
| 139 | Open-Sora | 🟡 ATENÇÃO | Desenvolvimento em andamento | MIT | ⚠️ Overlap | Text-to-video; menos proeminente que CogVideoX/Wan2GP. |
| 140 | CogVideoX | 🟢 ALTA | Ativo | MIT | ✅ Boa | Text-to-video Zhipu AI. |
| 141 | Wan2GP | 🟢 ALTA | Wan 2.2, 2026 | ~ | ✅ Boa | Alibaba. Boa integração ComfyUI. |
| 142 | LTX-Video | 🟢 ALTA | Ativo | ~ | ✅ Boa | Lightricks real-time DiT. |
| 143 | Mochi | 🟢 ALTA | Ativo | MIT | ✅ Boa | Genmo text-to-video. |
| 144 | FramePack | 🟡 ATENÇÃO | Ativo mas nicho | MIT | ✅ Boa | Frame interpolation, sub-categoria. |
| 145 | Blender | 🟢 ALTA | v5.2.1 LTS Aug 2026 | GPL | ✅ Boa | 3D creation suite, 2yr LTS. |
| 146 | Three.js | 🟢 ALTA | Ativo | MIT | ✅ Boa | Web 3D library. |
| 147 | Manim | 🟡 ATENÇÃO | Ativo | MIT | ✅ Boa | Math animation, nicho. |
| 148 | Remotion | 🟡 ATENÇÃO | Ativo | MIT | ✅ Boa | Programmatic video com React. |
| 149 | FFmpeg | 🟢 ALTA | v9.0.1 Aug 2026 | LGPL | ✅ Essencial | Standard indústria multimídia. |
| 150 | MoviePy | 🟡 ATENÇÃO | Baixa atividade | MIT | ⚠️ Overlap | Wrapper Python sobre FFmpeg. |
| 151 | Kdenlive | 🟢 ALTA | Ativo | GPL | ✅ Boa | NLE open source. |
| 152 | Shotcut | 🟢 ALTA | Ativo | GPL | ✅ Boa | NLE baseado MLT/FFmpeg. |
| 153 | OpenShot | 🟡 ATENÇÃO | v4.0 2026 | GPL | ⚠️ Overlap | Qt6 rewrite. Histórico de estabilidade. |

---

## 8. Áudio, Voz, Música e Transcrição

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 154 | WhisperX | 🟢 ALTA | v0.5+ (PyPI) | MIT | ⚠️ Overlap | Usa faster-whisper como backend. |
| 155 | faster-whisper | 🟢 ALTA | v1.2.1 Apr 2026 | MIT | ⚠️ Overlap | Dependência do WhisperX. Pode rodar standalone. |
| 156 | whisper.cpp | 🟢 ALTA | v1.8.1; 49.7k stars; 22.9k commits | MIT | ✅ Essencial | C/C++ port de OpenAI Whisper. Leve. |
| 157 | Piper | 🟢 ALTA | v1.8.0 Sep 2026 | MIT | ✅ Boa | Otimizado para Raspberry Pi/low-resource. |
| 158 | Coqui TTS | 🟡 ATENÇÃO | v0.27.5 Jan 2026 | MIT | ⚠️ Overlap | Fork idiap. Ecossistema fragmentado. |
| 159 | OpenVoice | 🟡 ATENÇÃO | V2 Apr 2024; baixa atividade 2025-2026 | MIT | ⚠️ Overlap | 37.3k stars mas commits parados. |
| 160 | RVC | 🟡 ATENÇÃO | Repo "in preparation" | MIT | ⚠️ Overlap | Voice conversion. RVC-Boss WebUI é mais ativo. |
| 161 | Bark | 🔴 REMOVER | Último update 2023 | MIT | 🔴 Deprecada | Suno pivotou. Bark.cpp fork é mais ativo. |
| 162 | AudioCraft/MusicGen | 🟡 ATENÇÃO | Stable mas não desenvolvido desde 2023 | MIT | ⚠️ Overlap | Modelo research. Alternativas melhores existem. |
| 163 | Amphion | 🟢 ALTA | Vevo2 Mar 2026; 10.3k stars | MIT | ✅ Boa | OpenMMLab. Toolkit TTS + audio generation. |
| 164 | Demucs | 🔴 REMOVER | Archived Meta Jan 2025 | MIT | 🔴 Deprecada | Use demucs.rs (Rust) ou community fork. |
| 165 | Ultimate Vocal Remover | 🟢 ALTA | v5.6; 26k stars | MIT | ✅ Boa | Interface prática separação vocal/instrumental. |
| 166 | Audacity | 🟢 ALTA | v4.0.0 Sep 2026 | GPL | ✅ Boa | Editor áudio clássico. |
| 167 | LMMS | 🟡 ATENÇÃO | Ativo; 10.3k stars | GPL | ⚠️ Overlap | DAW open source. Similar a Ardour. |
| 168 | Ardour | 🟢 ALTA | v9.2 Feb 2026 | GPL | ✅ Boa | DAW profissional. |

---

## 9. Local LLM, Serving, Roteamento e Gateways

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 169 | Ollama | 🟢 ALTA | Ativo; go-sdk/llama.cpp Sep 2026 | MIT | ✅ Essencial | Mais popular runner local. |
| 170 | llama.cpp | 🟢 ALTA | 127.7k stars; 22.9k commits | MIT | ✅ Essencial | Motor C/C++. Ollama usa internamente. |
| 171 | vLLM | 🟢 ALTA | 62.5k stars; PyTorch Foundation | Apache 2.0 | ✅ Essencial | High-throughput serving. |
| 172 | SGLang | 🟢 ALTA | v0.5.8 Jan 2026; a16z-funded | Apache 2.0 | ✅ Essencial | Strong vLLM competitor. |
| 173 | Text Generation Inference | 🔴 REMOVER | Maintenance mode since Dec 2025 | Apache 2.0 | 🔴 Legado | HF recomenda migrar para vLLM/SGLang. |
| 174 | LocalAI | 🟢 ALTA | v4.9.0 Aug 2026; 49k stars | MIT | ✅ Boa | OpenAI-compatible API local. Multi-modal. |
| 175 | LiteLLM | 🟡 ATENÇÃO | v1.99 Aug 2026 | MIT | ⚠️ Wrong category | LLM **gateway/router** para 100+ provedores. Não é local LLM. |
| 176 | Jan | 🟡 ATENÇÃO | v0.8.4; 44.3k stars | MIT | ⚠️ Overlap | Desktop client (ChatGPT-replacement), não engine. |
| 177 | GPT4All | 🔴 REMOVER | v3.10.0 Feb 2025; low activity | MIT | 🔴 Low activity | Nomic focus shifted. Jan/Ollama são melhores. |
| 178 | OpenRouter | 🟡 ATENÇÃO | Ativo Sep 2026 | Proprietary | ⚠️ Not OSS | Comercial, não open source. Cloud gateway. |
| 179 | Transformers | 🟡 ATENÇÃO | v5.15.1 2026; 152k stars | Apache 2.0 | ⚠️ Wrong category | Model-definition framework, não serving engine. |
| 180 | Sentence Transformers | 🟡 ATENÇÃO | v6.0 2026; 19k stars | Apache 2.0 | ⚠️ Wrong category | Embeddings/reranking, não LLM inference. |

---

## 10. Automação, Low-Code, No-Code e Workflows

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 181 | n8n | 🟢 ALTA | v2.38.3 Sep 2026 | Fair-code (Sustainable Use) | ✅ Boa | Fair-code, não OSI OSS. AI-focused pivot. |
| 182 | Activepieces | 🟢 ALTA | v0.86.3 Jul 2026 | MIT | ✅ Boa | Alternativa open source ao Zapier/Make. |
| 183 | Windmill | 🟢 ALTA | v1.802.0 Sep 2026 | AGPLv3 | ✅ Boa | Workflows e apps internos via scripts. Rust backend. |
| 184 | Trigger.dev | 🟢 ALTA | v4.6.0 Sep 2026 | Apache 2.0 | ✅ Boa | TypeScript-native job automation. |
| 185 | Temporal | 🟢 ALTA | v1.31.2 Jul 2026 | MIT | ✅ Boa | Enterprise-grade durable workflows. Industry standard. |
| 186 | Kestra | 🟢 ALTA | v2.0 Sep 2026 | Apache 2.0 | ✅ Boa | Major v2 rewrite. MCP server. Enterprise. |
| 187 | Apache Airflow | 🟢 ALTA | v3.3.0 Aug 2026 | Apache 2.0 | ✅ Boa | Industry standard DAG orchestration. V2 EOL Apr 2026. |
| 188 | Dagster | 🟢 ALTA | v1.13.20 Aug 2026 | Apache 2.0 | ✅ Boa | Data-asset-centric. |
| 189 | Prefect | 🟢 ALTA | v3.8.5 Sep 2026 | Apache 2.0 | ✅ Boa | ControlFlow para AI workflows. |
| 190 | Dagger | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | Dev environment automation. CI/CD as code. |
| 191 | Flowise | 🔴 REMOVER | **ARCHIVED** Aug 2026 | MIT | 🔴 DEAD | Wound down Jul-Aug 2026. Code frozen. Do not use. |
| 192 | Langflow | 🟢 ALTA | v1.9.x May 2026 | MIT | ✅ Boa | 154k stars. AI agent builder visual. |
| 193 | Dify | 🟢 ALTA | v1.17.0 2026 | Apache 2.0 derivative | ✅ Boa | 154k stars. Agentic workflows + RAG. |
| 194 | Typebot | 🟡 ATENÇÃO | v3.13.2+ 2026 | Fair Source | ⚠️ License | CVE-2025-65098 HIGH severity. Fair Source, não OSI. |
| 195 | Botpress CE | 🟡 ATENÇÃO | v12.30.x (2022-2023) | MIT | ⚠️ Overlap | v12 old; v13+ é comercial. CE community edition atrasa. |

---

## 11. UI/UX, Design, Frontend e App Builders

> ⚠️ **Aviso de coesão**: Esta categoria mistura design tools, low-code builders, CMS, BaaS, e-commerce e UI primitives. Recomenda-se subdividir.

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 196 | Penpot | 🟢 ALTA | v2.17.2 Aug 2026 | MPL 2.0 | ✅ Boa | Open-source Figma alternative. 57k stars. |
| 197 | Appsmith | 🟢 ALTA | v2.3 2026 | Apache 2.0 | ✅ Boa | **Deprecando AI datasources** até Sep 30 2026. |
| 198 | ToolJet | 🟢 ALTA | v3.20.196-lts Jul 2026 | AGPL-3.0 | ✅ Boa | AI-native platform. "ToolJet AI" enterprise. |
| 199 | Budibase | 🟢 ALTA | v3.43.0 Aug 2026 | GPL v3/MPL | ✅ Boa | AI agents. Self-hostable. |
| 200 | NocoDB | 🟢 ALTA | Ativo | MIT | ✅ Boa | 60k+ stars. Airtable alternative. |
| 201 | Baserow | 🟢 ALTA | Ativo | AGPL | ✅ Boa | Spreadsheet-database hybrid. |
| 202 | Directus | 🟡 ATENÇÃO | v12.3.0 Aug 2026 | MSCL | ⚠️ License | Source-available, não OSI-approved. 45M+ downloads. |
| 203 | Strapi | 🟡 ATENÇÃO | v5.52.2 Aug 2026 | Source-available | ⚠️ License | License não-OSI. 72k stars. |
| 204 | Payload CMS | 🟢 ALTA | Ativo | MIT | ✅ Boa | Node.js/Next.js moderno. |
| 205 | TinaCMS | 🟡 ATENÇÃO | Baixa atividade | MIT | ⚠️ Overlap | Menos ativo que Strapi/Payload. |
| 206 | Supabase | 🟢 ALTA | Ativo | MIT/Apache 2.0 | ✅ Boa | 75k+ stars. Postgres platform. pgvector, MCP. |
| 207 | PocketBase | 🟡 ATENÇÃO | v0.40.2 Aug 2026 | MIT | ⚠️ Risk | **PRs disabled** por LLM spam. Pre-v1.0. |
| 208 | Hasura | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | GraphQL engine. Enterprise. |
| 209 | PostGraphile | 🟡 ATENÇÃO | Baixa atividade | MIT | ⚠️ Overlap | Menos ativo que Hasura. Nicho. |
| 210 | Medusa | 🟢 ALTA | v2.20.0 Aug 2026 | MIT | ✅ Boa | 36k stars. "Commerce platform for agents". |
| 211 | Vendure | 🟡 ATENÇÃO | Baixa atividade | MIT | ⚠️ Overlap | Menos ativo que Medusa. |
| 212 | Saleor | 🟡 ATENÇÃO | Baixa atividade | MIT | ⚠️ Overlap | Menos ativo que Medusa. |
| 213 | GrapesJS | 🟡 ATENÇÃO | Baixa atividade | MIT | ⚠️ Overlap | Web builder framework, nicho. |
| 214 | shadcn/ui | 🟢 ALTA | Ativo | MIT | ⚠️ Wrong category | UI primitives, não app builder. |
| 215 | Radix UI | 🟢 ALTA | Ativo | MIT | ⚠️ Wrong category | Unstyled accessible components, não app builder. |

---

## 12. Analytics, Observabilidade, Produto e Replay

> **Aviso de coesão**: Web analytics (PostHog, Plausible, Umami, Matomo) ≠ Infra observability (Grafana, Prometheus, Loki, Tempo) ≠ BI (Metabase, Superset). Sub-categorias recomendadas.

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 216 | PostHog | 🟢 ALTA | Ativo | MIT | ✅ Boa | 39k stars. All-in-one product platform. |
| 217 | Matomo | 🟢 ALTA | v5.14/v6.0 beta Sep 2026 | GPL v3 | ✅ Boa | 21k stars. 15+ anos ativo. |
| 218 | Plausible | 🟢 ALTA | v3.2.1 2026 | AGPLv3 | ✅ Boa | Privacy-first. CVE-2026-8467 corrigido. |
| 219 | Umami | 🟢 ALTA | v3.3.1 2026 | MIT | ✅ Boa | 38k stars. Leve e privacy-first. |
| 220 | Metabase | 🟢 ALTA | v0.62.6 Jul 2026 | AGPL | ✅ Boa | 49k stars. BI/embedded analytics. |
| 221 | Apache Superset | 🟢 ALTA | v6.1.0 May 2026 | Apache 2.0 | ✅ Boa | 74k stars. ASF. Enterprise BI. |
| 222 | Grafana | 🟢 ALTA | v13.3.0 Sep 2026 | AGPL | ✅ Essencial | Observability standard. AI assistant, Git Sync. |
| 223 | Prometheus | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Essencial | CNCF. Industry standard metrics. |
| 224 | Loki | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Essencial | Log aggregation, ecossistema Grafana. |
| 225 | Tempo | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Essencial | Distributed tracing. |
| 226 | OpenTelemetry Collector | 🟢 ALTA | v0.159.0/v1.64.0 2026 | Apache 2.0 | ✅ Essencial | CNCF standard. 160 releases. |
| 227 | SigNoz | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | 32k stars. OpenTelemetry-native. |
| 228 | OpenObserve | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | Logs, metrics, traces, analytics. |
| 229 | Sentry | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | Industry standard error tracking. |
| 230 | Highlight.io | 🟡 ATENÇÃO | Info limitada | ? | ⚠️ Overlap | Session replay. Menos conhecido que PostHog. |
| 231 | OpenReplay | 🟡 ATENÇÃO | Info limitada | ? | ⚠️ Overlap | Session replay self-hosted. Comunidade menor. |

---

## 13. Produtividade, Colaboração, CRM, Suporte e Publicação

> **Aviso de coesão**: Esta categoria mistura scheduling (Cal.com), messaging (Mattermost, Zulip), CRM (Twenty, Mautic), notes (Joplin, Logseq), file storage (Nextcloud, Immich) e social media (Postiz, Mixpost). Sub-categorias recomendadas.

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 232 | Cal.com | 🟢 ALTA | Ativo | MIT | ✅ Boa | Cal.diy para self-hosting. |
| 233 | Documenso | 🟡 ATENÇÃO | Info limitada | ? | ⚠️ Overlap | DocuSign alternative. Baixa visibilidade. |
| 234 | Plane | 🟡 ATENÇÃO | Info limitada | ? | ⚠️ Overlap | Project management. Menos ativo. |
| 235 | Mattermost | 🟢 ALTA | Ativo | MIT | ✅ Boa | Slack alternative. Enterprise messaging. |
| 236 | Zulip | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | Threaded messaging. |
| 237 | Rocket.Chat | 🟢 ALTA | Ativo | MIT | ✅ Boa | Slack/Teams alternative. |
| 238 | Chatwoot | 🟢 ALTA | Ativo | MIT | ✅ Boa | WhatsApp/CRM platform. |
| 239 | Twenty | 🟡 ATENÇÃO | Ativo | MIT | ✅ Boa | CRM moderno open source. Menor/mais novo. |
| 240 | Mautic | 🟡 ATENÇÃO | Ativo | Apache 2.0 | ✅ Boa | Email marketing/CRM. |
| 241 | Postiz | 🟡 ATENÇÃO | Info limitada | ? | ⚠️ Overlap | Social media scheduling. Baixa visibilidade. |
| 242 | Mixpost | 🔴 REMOVER | Muito baixa atividade | ? | 🔴 Não viável | Provavelmente dead. |
| 243 | AppFlowy | 🟡 ATENÇÃO | Ativo | MIT | ✅ Boa | Notion alternative. |
| 244 | AFFiNE | 🟡 ATENÇÃO | Ativo | Dual-license (MIT + source-available backend) | ✅ Boa | Workspace local-first. Licença mista. |
| 245 | Logseq | 🟢 ALTA | Ativo | MIT | ✅ Boa | Outliner/knowledge base local-first. |
| 246 | Joplin | 🟢 ALTA | Ativo | MIT | ✅ Boa | Evernote alternative. Markdown sync. |
| 247 | Memos | 🟡 ATENÇÃO | Ativo | MIT | ✅ Boa | Self-hosted micro-notes. Nicho. |
| 248 | Outline | 🟡 ATENÇÃO | Ativo | MIT | ✅ Boa | Wiki/documentação para equipes. |
| 249 | BookStack | 🟢 ALTA | Ativo | MIT | ✅ Boa | Wiki simples e estruturada. |
| 250 | Wiki.js | 🟡 ATENÇÃO | Ativo | MIT | ✅ Boa | Wiki moderna com múltiplos backends. |
| 251 | Immich | 🟢 ALTA | Ativo | MIT | ✅ Boa | Google Photos alternative. Self-hosted. |
| 252 | Nextcloud | 🟢 ALTA | Ativo | AGPLv3 | ✅ Boa | OwnCloud fork. File sync + productivity suite. |

---

## 14. Infra, Deploy, Self-Hosting e DevOps

> **Aviso de coesão**: Boa coesão. Sub-grupos claros: PaaS (Coolify, Dokploy, CapRover, Dokku), container mgmt (Portainer), reverse proxy (Traefik, Caddy, Nginx), storage (MinIO), secrets (Vaultwarden), IAM (Keycloak, Zitadel).

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 253 | Coolify | 🟢 ALTA | Ativo | MIT | ✅ Boa | PaaS self-hosted. Docker-based deploy. |
| 254 | Dokploy | 🟢 ALTA | Ativo | MIT | ✅ Boa | Modern PaaS alternative. |
| 255 | CapRover | 🟡 ATENÇÃO | Baixa atividade | MIT | ⚠️ Overlap | Docker-based PaaS. Menos ativo que Coolify/Dokploy. |
| 256 | Dokku | 🟢 ALTA | Ativo | MIT | ✅ Boa | Heroku-like PaaS. Muito maduro. |
| 257 | Portainer CE | 🟢 ALTA | Ativo | MIT | ✅ Boa | Docker/K8s management UI. |
| 258 | Traefik | 🟢 ALTA | Ativo | MIT | ✅ Essencial | Reverse proxy/load balancer. |
| 259 | Caddy | 🟢 ALTA | Ativo | MIT | ✅ Boa | HTTPS automático. Config simples. |
| 260 | Nginx Proxy Manager | 🟢 ALTA | Ativo | MIT | ✅ Boa | GUI para proxy reverso e SSL. |
| 261 | MinIO | 🟢 ALTA | Ativo | AGPLv3 | ✅ Boa | S3-compatible object storage. |
| 262 | Vaultwarden | 🟢 ALTA | Ativo | MIT | ✅ Boa | Bitwarden-compatible password manager. |
| 263 | Keycloak | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Essencial | CNCF. SSO, OAuth2, OIDC, SAML. |
| 264 | Zitadel | 🟢 ALTA | Ativo | MIT | ✅ Boa | Ory-backed IAM. Modern alternative. |

---

## 15. Segurança, Auditoria e Hardening

> **Aviso de coesão**: Excelente coesão. Todas as 12 ferramentas são de segurança. Sub-grupos claros.

| # | Ferramenta | Viabilidade | Última Atualização | Licença | Coesão | Observação |
|---|-----------|-------------|-------------------|---------|--------|------------|
| 265 | Trivy | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Essencial | CNCF. Container vulnerability scanner. |
| 266 | Grype | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | Container image vulnerability scanner. |
| 267 | Syft | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Boa | Container image SBOM generator. |
| 268 | Gitleaks | 🟢 ALTA | Ativo | MIT | ✅ Boa | Secrets detection in Git repos. |
| 269 | TruffleHog | 🟢 ALTA | Ativo | MIT | ✅ Boa | Secrets detection. |
| 270 | OWASP ZAP | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Essencial | DAST web security scanner. |
| 271 | Nuclei | 🟢 ALTA | Ativo | MIT | ✅ Boa | Fast vulnerability scanner. |
| 272 | Wazuh | 🟢 ALTA | Ativo | GPL v2 | ✅ Essencial | Open-source XDR/SIEM. |
| 273 | Suricata | 🟢 ALTA | Ativo | GPL v2 | ✅ Essencial | Network IDS/IPS. |
| 274 | Falco | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Essencial | CNCF. Runtime security/behavior monitoring. |
| 275 | Open Policy Agent | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Essencial | CNCF. Policy-as-code. Industry standard. |
| 276 | Kyverno | 🟢 ALTA | Ativo | Apache 2.0 | ✅ Essencial | Kubernetes policy engine. |

---

## 🔴 Ferramentas a Remover do Catálogo

| # | Ferramenta | Motivo | Categoria Original |
|---|-----------|--------|-------------------|
| 5 | AutoGen | Superseded by MAF 1.0 | Agent frameworks |
| 6 | Semantic Kernel | Superseded by MAF 1.0 | Agent frameworks |
| 13 | AutoGPT | Abandoned | Agent frameworks |
| 14 | BabyAGI | Inactive | Agent frameworks |
| 18 | OpenAgents | No evidence of maintenance | Agent frameworks |
| 26 | Roo Code | 4 stars, tiny fork | Coding agents |
| 29 | Devika | 1 star, experimental | Coding agents |
| 27 | Tabby | GitHub "Archived" badge | Coding agents |
| 22 | OpenHands SDK | Duplicate of OpenHands | Coding agents |
| 27 | Tabby | GitHub "Archived" badge | Coding agents |
| 29 | Devika | 1 star, experimental | Coding agents |
| 68 | MCPJam Inspector | Less prominent than official | MCP |
| 69 | AutoMCP | No evidence | MCP |
| 71 | MCP-SandboxScan | Academic/research only | MCP security |
| 72 | AgentTrust | Niche, part of CAMEL-AI | MCP security |
| 73 | MCPSHIELD | Less prominent than mcp-scan | MCP security |
| 74 | MCP Pitfall Lab | Likely academic | MCP benchmark |
| 83 | EasyOCR | Maintenance inactive | OCR |
| 126 | YaCy | Low activity | Search |
| 130 | AUTOMATIC1111 | Static since Feb 2025 | Image |
| 131 | Forge | Derivative, stalled | Image |
| 133 | Fooocus | LTS only | Image |
| 161 | Bark | Abandoned since 2023 | TTS |
| 164 | Demucs | Archived by Meta Jan 2025 | Audio |
| 173 | TGI | Maintenance mode since Dec 2025 | LLM serving |
| 177 | GPT4All | Low activity since Feb 2025 | Local LLM |
| 180 | Sentence Transformers | Wrong category (embeddings) | LLM |
| 179 | Transformers | Wrong category (framework) | LLM |
| 178 | OpenRouter | Commercial, not OSS | LLM gateway |
| 175 | LiteLLM | Wrong category (gateway) | Local LLM |
| 176 | Jan | Client, not engine | Local LLM |
| 191 | Flowise | **ARCHIVED** Aug 2026 | Workflow |
| 194 | Typebot | Fair Source + HIGH CVE | Workflow |
| 242 | Mixpost | Likely dead | Productivity |

---

## 🟡 Ferramentas com Ressalva (Manter com Aviso)

| # | Ferramenta | Ressalva |
|---|-----------|----------|
| 3 | LlamaIndex | Mais data indexing que orquestração |
| 7 | Agno | Framework menor, menos visibilidade |
| 15 | SuperAGI | Comunidade moderada |
| 17 | Langroid | Nicho |
| 28 | Plandex | Emergente |
| 30 | Goose | Bom mas diferente do padrão coding agent |
| 32-35 | Repomix/gitingest/Graphify | Utilities, não coding agents |
| 49-62 | modelcontextprotocol/servers refs | São reference servers dentro do mesmo repo |
| 64-66 | Smithery/MCP.so/Glama | Registries, não infraestrutura crítica |
| 71 | MCP-SandboxScan | Acadêmico |
| 86 | Khoj | Cloud deprecated, self-hosted only |
| 89 | Zep | Enterprise-focused |
| 97 | Promptfoo | Adquirido por OpenAI |
| 100 | Helicone | Adquirido por Mintlify |
| 109-111 | Meilisearch/Typesense/Vespa | Keyword search, não vetor puro |
| 112 | Neo4j | Graph DB, não vetor |
| 120 | Apache Nutch | Hadoop-based, enterprise |
| 129 | ComfyUI extensions (135-138) | Extensions, não standalone |
| 140 | Open-Sora | Menos proeminente |
| 154-155 | WhisperX/faster-whisper | Overlap |
| 158 | Coqui TTS | Fork, ecossistema fragmentado |
| 159 | OpenVoice | Low commit activity |
| 167 | LMMS | Similar a Ardour |
| 174 | LocalAI | Platform wrapping multiple engines |
| 181 | n8n | Fair-code, não OSI OSS |
| 202 | Directus | MSCL license |
| 203 | Strapi | Source-available |
| 207 | PocketBase | PRs disabled, pre-v1.0 |
| 214-215 | shadcn/Radix | UI primitives, não app builders |
| 218-221 | Web analytics | Diferente de infra observability |
| 210-212 | Medusa/Vendure/Saleor | E-commerce |

---

## 📋 Matriz de Decisão Rápida

Para cada ferramenta considerar estas colunas ao decidir se instalar/testar:

| Coluna | Valores |
|--------|---------|
| **Viabilidade** | 🟢 Alta / 🟡 Atenção / 🔴 Remover |
| **Licença** | OSI (MIT/Apache/GPL) / Fair-code / Source-available / Proprietary |
| **Self-host** | ✅ Sim / ⚠️ Parcial / ❌ Cloud-only |
| **MCP** | ✅ Sim / ⚠️ Parcial / ❌ Não |
| **dev-Brain fit** | ✅ Alta / ⚠️ Média / ❌ Baixa |
| **Risco segurança** | 🔴 Alto / 🟡 Médio / 🟢 Baixo |
| **Prioridade teste** | P1 (essencial) / P2 (alto) / P3 (médio) / P4 (baixo) |

### Prioridades recomendadas para dev-Brain:

**P1 — Essencial**: Ollama, llama.cpp, Qdrant, Chroma, pgvector, LangGraph, CrewAI, OpenHands, Aider, Cline, Continue, Docling, Marker, RAGFlow, LightRAG, GraphRAG, Langfuse, Promptfoo, n8n, Playwright, FFmpeg, Whisper.cpp, Trivy, Semgrep, Gitleaks, Portainer, Coolify, Grafana, PostHog

**P2 — Alto**: Mastra, OpenAI Agents SDK, vLLM, SGLang, LocalAI, Haystack, AnythingLLM, Mem0, Letta, Crawl4AI, Firecrawl, browser-use, ComfyUI, InvokeAI, InvokeAI, Langflow, Dify, Activepieces, Windmill, Trigger.dev, Temporal, Airflow, Supabase, Directus, Penpot, Mattermost, Zulip, Nextcloud, Immich

**P3 — Médio**: Agno, PydanticAI, smolagents, CAMEL-AI, DSPy, MCP tools/security, WhisperX, Amphion, Piper, mcp-scan, AnythingLLM, Memos, AppFlowy, Logseq, Joplin, BookStack

**P4 — Baixo**: Ferramentas nicho, extensions, ou com sobreposição significativa com itens P1-P3

---

## 📌 Notas sobre Licença e Modelo de Negócio

### Open source puro (OSI-approved):
MIT, Apache 2.0, GPL v2/v3, BSD, MPL 2.0

### Fair-code / Source-available (não OSI):
- **n8n**: Sustainable Use License (fair-code)
- **Typebot**: Functional Source License
- **Directus**: MSCL (source-available)
- **Strapi**: Source-available
- **Medusa**: MIT (real OSS, mas núcleo comercial opcional)
- **AFFiNE**: Dual-license MIT + source-available backend

### Adquiridas/Comerciais:
- **Promptfoo** → OpenAI (ainda OSS)
- **Helicone** → Mintlify (gateway beta)
- **Flowise** → Wound down/dead
- **OpenRouter** → Comercial puro
- **Cal.com** → Produto principal privado, community = Cal.diy

### Mantenção especial:
- **AutoGen/Semantic Kernel**: Substituídos por MAF 1.0 (2026)
- **TGI**: Maintenance mode (HF recomenda vLLM/SGLang)
- **EasyOCR**: Maintenance inactive
- **Bark/Demucs**: Abandoned/archived
- **Flowise**: Archived Aug 2026
- **GPT4All**: Low activity since Feb 2025
- **AUTOMATIC1111/Forge/Fooocus**: Stalled/deprecated
- **Tabby**: GitHub "Archived" badge
- **PocketBase**: PRs disabled due to LLM spam

---

## 🔗 Ligações com Outros Arquivos do dev-Brain

- [[_toolbox]] — Skills/agents/plugins disponíveis para automação
- [[know/opensource-tools.md]] — Catálogo básico de ferramentas OSS
- [[routing]] — Qual brain consultar por projeto
- [[Home]] — Mapa principal do dev-Brain
- [[00-index]] — Inventário completo do vault

---

> **Última validação**: 2026-09-15 via pesquisa de mercado paralela
> **Próxima revisão recomendada**: 2026-12-15 (trimestral)
> **Fonte**: 5 agentes de pesquisa paralelos, websearch por ferramenta
> **Cobertura**: 276 ferramentas, 15 categorias, ~90% validadas
