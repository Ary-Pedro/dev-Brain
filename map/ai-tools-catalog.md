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
categories: 15
tools_total: 276
tools_active: ~240
tools_removed: ~36
tools_reviewed: true
---

# Catálogo de Ferramentas Open Source — Validado pelo Mercado

> **276 ferramentas em 15 categorias**, com resumo objetivo de finalidade, validação de mercado (2026-09-15) e status de manutenção.
> Ferramentas deprecadas/inativas foram removidas ou marcadas explicitamente.
> Cada ferramenta com **Resumo** (finalidade do repo) + **Status** (viabilidade atual).

---

## Legenda de Status

| Símbolo        | Significado                                                                 |
| -------------- | --------------------------------------------------------------------------- |
| 🟢 **ATIVA**   | Manutenção ativa, última atualização < 6 meses, comunidade viva             |
| 🟡 **ATENÇÃO** | Ativa mas com ressalva: licença não-OSI, aquisição, baixa atividade recente |
| ⬜ **REMOVIDA** | Deprecada, abandonada, ou substituída — não recomendada para novos projetos |

---

## 1. Agentes, Frameworks e Orquestração

| #   | Ferramenta        | Resumo                                                                                                          | Status     | Licença    |
| --- | ----------------- | --------------------------------------------------------------------------------------------------------------- | ---------- | ---------- |
| 1   | LangGraph         | Motor de orquestração de agentes com estado, ciclos e branches. Parte do ecossistema LangChain.                 | 🟢 ATIVA   | MIT        |
| 2   | LangChain         | Plataforma base para chains, tools, RAG e agentes. Canal de distribuição do LangGraph.                          | 🟢 ATIVA   | MIT        |
| 3   | LlamaIndex        | Indexação e retrieval sobre dados para RAG. Mais data framework que orquestração pura.                          | 🟡 ATENÇÃO | Apache 2.0 |
| 4   | CrewAI            | Framework para criar "crews" com papéis, tarefas e colaboração entre agentes.                                   | 🟢 ATIVA   | MIT        |
| 5   | AutoGen           | ⬜ REMOVIDO. Framework multiagente da Microsoft agora em maintenance mode. Substituído por MAF 1.0 (abril 2026). | ⬜ LEGADO   | MIT        |
| 6   | Semantic Kernel   | ⬜ REMOVIDO. Framework enterprise da Microsoft substituído por MAF 1.0.                                          | ⬜ LEGADO   | MIT        |
| 7   | Agno              | Framework leve para agentes com ferramentas, memória e suporte multimodal.                                      | 🟡 ATENÇÃO | Apache 2.0 |
| 8   | PydanticAI        | Agentes Python com tipagem forte e validação via Pydantic.                                                      | 🟢 ATIVA   | MIT        |
| 9   | Mastra            | Framework TypeScript para agentes, workflows, memória e avaliação com sandbox.                                  | 🟢 ATIVA   | MIT        |
| 10  | OpenAI Agents SDK | SDK oficial da OpenAI para agentes, handoffs, tracing e tools.                                                  | 🟢 ATIVA   | MIT        |
| 11  | smolagents        | Framework minimalista da Hugging Face para agentes com execução de código.                                      | 🟢 ATIVA   | Apache 2.0 |
| 12  | MetaGPT           | Simula equipe de software (PM, arquiteto, engenheiro, QA) para desenvolvimento automatizado.                    | 🟡 ATENÇÃO | MIT        |
| 13  | AutoGPT           | ⬜ REMOVIDO. Agente goal-driven pioneiro, mas abandonado. Não usar em projetos novos.                            | ⬜ DEAD     | MIT        |
| 14  | BabyAGI           | ⬜ REMOVIDO. Exemplo clássico de loop de tarefas, mas manutenção mínima.                                         | ⬜ DEAD     | MIT        |
| 15  | SuperAGI          | Plataforma para agentes autônomos com UI e ferramentas. Comunidade moderada.                                    | 🟡 ATENÇÃO | MIT        |
| 16  | CAMEL-AI          | Framework para simulações, role-playing e colaboração entre agentes com backing acadêmico ICLR 2026.            | 🟢 ATIVA   | MIT        |
| 17  | Langroid          | Framework Python para agentes conversacionais com foco em local LLM. Nicho.                                     | 🟡 ATENÇÃO | MIT        |
| 18  | OpenAgents        | ⬜ REMOVIDO. Sem evidência de manutenção ativa.                                                                  | ⬜ DEAD     | ?          |
| 19  | Haystack          | Pipelines de busca, RAG e agentes para produção pela deepset.ai. Mais RAG que orquestração pura.                | 🟢 ATIVA   | Apache 2.0 |
| 20  | DSPy              | Otimiza prompts e pipelines LLM como programas, não como texto markdown. Stanford/NLP.                          | 🟢 ATIVA   | Apache 2.0 |

---

## 2. Coding Agents, Engenharia de Código e dev-Brain

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 21 | OpenHands | Agente open source para editar, testar e executar tarefas em repositórios com sandbox. Top-tier. | 🟢 ATIVA | MIT |
| 22 | Aider | Edita código via terminal com contexto Git e arquivos. Rápido e barato por feature. | 🟢 ATIVA | MIT |
| 23 | Continue.dev | Assistente open source para VS Code/JetBrains com modelos locais e remotos. | 🟢 ATIVA | MIT |
| 24 | Cline | Agente no VS Code que edita arquivos, roda comandos e usa MCP. Autônomo. | 🟢 ATIVA | MIT |
| 25 | Roo Code | ⬜ REMOVIDO. Fork do Cline com 4 stars. Não viável como alternativa independente. | ⬜ DEAD | MIT |
| 26 | Tabby | ⬜ REMOVIDO. Autocomplete open source self-hosted, mas GitHub marca como Archived. | ⬜ LEGADO | Apache 2.0 |
| 27 | Plandex | Planeja e aplica mudanças grandes em codebases via terminal. Emergente. | 🟡 ATENÇÃO | Apache 2.0 |
| 28 | Devika | ⬜ REMOVIDO. Agente experimental com 1 star. Explicitamente early-stage. | ⬜ DEAD | MIT |
| 29 | Goose | Agente open source para automação dev e tarefas locais. MCP-native, Linux Foundation/AAIF. | 🟢 ATIVA | Apache 2.0 |
| 30 | OpenCode | Alternativa CLI/terminal para fluxo de código com LLM. 14k+ commits. | 🟢 ATIVA | MIT |
| 31 | Repomix | Empacota repositório em arquivo/contexto otimizado para LLM. Utility, não coding agent. | 🟢 ATIVA | MIT |
| 32 | gitingest | Transforma repositórios Git em texto ingerível por IA. Similar ao Repomix. | 🟡 ATENÇÃO | MIT |
| 33 | Graphify | Gera grafo/visualização de código e dependências. Pertence a infra/dev-Brain. | 🟢 ATIVA | MIT |
| 34 | Sourcebot | Busca self-hosted em repositórios para contexto e auditoria. | 🟡 ATENÇÃO | MIT |
| 35 | Semgrep | SAST rápido com regras para segurança e padrões de código. $193M funding. | 🟢 ATIVA | AGPL |
| 36 | SonarQube Community | Métricas, bugs, smells e cobertura. Community Build substitui Community Edition. | 🟢 ATIVA | LGPL |
| 37 | Ruff | Linter/formatter Python absurdamente rápido. | 🟢 ATIVA | MIT |
| 38 | Biome | Formatter/linter para JS/TS, alternativa moderna ao ESLint/Prettier. 500 regras. | 🟢 ATIVA | MIT |
| 39 | ESLint | Linter padrão de fato no ecossistema JavaScript/TypeScript. | 🟢 ATIVA | MIT |
| 40 | Prettier | Formatação automática para reduzir guerra religiosa inútil. | 🟢 ATIVA | MIT |
| 41 | Vitest | Test runner moderno para Vite/JS/TS. | 🟢 ATIVA | MIT |
| 42 | Playwright | Automação cross-browser para testes e scraping. Microsoft-backed. | 🟢 ATIVA | Apache 2.0 |
| 43 | Cypress | Testes end-to-end com foco em frontend. | 🟢 ATIVA | MIT |
| 44 | Storybook | Catálogo de componentes, documentação e testes visuais para UI. | 🟢 ATIVA | MIT |
| 45 | Testcontainers | Sobe bancos e serviços reais em containers para testes de integração. | 🟢 ATIVA | Apache 2.0 |
| 46 | Stryker | Testa qualidade dos testes por mutação de código. v10.0.0 Aug 2026. | 🟢 ATIVA | MIT |
| 47 | CodeQL | Análise semântica de código para vulnerabilidades. GitHub-maintained. | 🟢 ATIVA | Apache 2.0 |

---

## 3. MCP, Plugins, Skills e Servidores de Ferramenta

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 49 | modelcontextprotocol/servers | Coleção oficial de servidores MCP. Backbone do ecossistema padrão Anthropic/protocolo aberto. | 🟢 ATIVA | MIT |
| 50 | Filesystem MCP | Dá acesso controlado a arquivos locais para agentes. Reference server. | 🟢 ATIVA | MIT |
| 51 | Git MCP | Permite operações Git (commit, diff, push) para agentes. Reference server. | 🟢 ATIVA | MIT |
| 52 | GitHub MCP | Integra issues, PRs, repositórios e workflows do GitHub para agentes. | 🟢 ATIVA | MIT |
| 53 | Postgres MCP | Consulta e manipula bancos PostgreSQL via agente. Microsoft preview Jul 2026. | 🟡 ATENÇÃO | MIT |
| 54 | SQLite MCP | Acesso leve a bancos SQLite locais para agentes. Múltiplas implementações. | 🟡 ATENÇÃO | MIT |
| 55 | Slack MCP | Integra mensagens, canais e busca no Slack para agentes. | 🟢 ATIVA | MIT |
| 56 | Google Drive MCP | Busca e leitura de documentos no Google Drive para agentes. | 🟡 ATENÇÃO | MIT |
| 57 | Puppeteer MCP | Controle de navegador via Puppeteer para agentes. Menos proeminente que Playwright MCP. | 🟡 ATENÇÃO | MIT |
| 58 | Playwright MCP | Automação browser robusta para agentes. Microsoft oficial @playwright/mcp. | 🟢 ATIVA | Apache 2.0 |
| 59 | Fetch MCP | Faz fetch de páginas/URLs para agentes. Reference server. | 🟡 ATENÇÃO | MIT |
| 60 | Brave Search MCP | Busca web via Brave Search para agentes. Free tier disponível. | 🟢 ATIVA | MIT |
| 61 | Memory MCP | Memória persistente simples para agentes. Reference server oficial. | 🟢 ATIVA | MIT |
| 62 | Sequential Thinking MCP | Ferramenta de decomposição passo a passo para raciocínio de agentes. | 🟢 ATIVA | MIT |
| 63 | Context7 | Busca documentação atualizada para libs/frameworks em tempo real para agentes. | 🟢 ATIVA | MIT |
| 64 | Smithery | Diretório/instalador de servidores MCP. Agora parte da Arcade.dev. | 🟡 ATENÇÃO | ? |
| 65 | MCP.so | Catálogo comunitário de servidores MCP. Diretório útil mas não infraestrutura crítica. | 🟡 ATENÇÃO | ? |
| 66 | Glama MCP Directory | Maior registry de MCP servers (72k+ servers). Busca e descoberta. | 🟢 ATIVA | MIT |
| 67 | MCP Inspector | Debug/teste de servidores MCP localmente. Reference tool oficial. | 🟢 ATIVA | MIT |
| 68 | MCPJam Inspector | Inspeção de tools, prompts, resources e OAuth para MCP. Menos proeminente. | ⬜ REMOVIDA | ? |
| 69 | AutoMCP | Gera servidores MCP a partir de specs OpenAPI. Sem evidência de manutenção. | ⬜ REMOVIDA | ? |
| 70 | mcp-scan | Scanner para avaliar riscos em servidores MCP. 610 stars, invariantlabs-ai. | 🟢 ATIVA | MIT |
| 71 | MCP-SandboxScan | Executa/análise ferramentas MCP em sandbox WASM. Pesquisa acadêmica (arXiv Jan 2026). | ⬜ REMOVIDA | ? |
| 72 | AgentTrust | Intercepta chamadas de tools e classifica risco antes de executar. Parte CAMEL-AI. | 🟡 ATENÇÃO | ? |
| 73 | MCPSHIELD | Framework/taxonomia de defesa para ecossistema MCP. Menos proeminente que mcp-scan. | 🟡 ATENÇÃO | ? |
| 74 | MCP Pitfall Lab | Laboratório para testar ataques e más práticas em MCP. Provavelmente acadêmico. | ⬜ REMOVIDA | ? |

---

## 4. RAG, OCR, Documentos, Memória e Knowledge Base

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 75 | Docling | Converte PDF/DOCX/PPTX/imagens para estrutura rica e RAG-ready. IBM/LF AI. | 🟢 ATIVA | Apache 2.0 |
| 76 | Marker | Converte PDF para Markdown com foco em layout. Usa Surya OCR. Datalab. | 🟢 ATIVA | MIT |
| 77 | MinerU | Extração estruturada de PDFs científicos/documentais. Bytedance. VLM+OCR dual engine. | 🟢 ATIVA | MinerU License |
| 78 | Unstructured | Ingestão de PDF, HTML, DOCX, e-mails e outros formatos para pipelines de dados. | 🟢 ATIVA | Apache 2.0 |
| 79 | Apache Tika | Extrai texto/metadados de muitos formatos de arquivo. Java-based, Apache Foundation. | 🟢 ATIVA | Apache 2.0 |
| 80 | Tesseract OCR | OCR clássico, maduro e open source. Baseline de referência. | 🟢 ATIVA | Apache 2.0 |
| 81 | PaddleOCR | OCR moderno multilíngue com layout. PaddlePaddle ecosystem. PP-OCRv6 SOTA. | 🟢 ATIVA | Apache 2.0 |
| 82 | Surya OCR | OCR e análise de layout para documentos complexos. 650M param VLM. Datalab. | 🟢 ATIVA | MIT |
| 83 | EasyOCR | ⬜ REMOVIDA. OCR Python simples, mas manutenção inativa (Snyk flag). Substituído por Marker/Surya/PaddleOCR. | ⬜ DEAD | MIT |
| 84 | RAGFlow | Plataforma open source para RAG com parsing, chunking e UI. 90k+ stars, Infiniflow. | 🟢 ATIVA | AGPL |
| 85 | AnythingLLM | Chat com documentos, workspaces e modelos locais/remotos. Local-first AI assistant. | 🟢 ATIVA | MIT |
| 86 | Khoj | Assistente pessoal com busca em notas, documentos e web. Cloud deprecated, agora self-hosted only. | 🟡 ATENÇÃO | AGPL |
| 87 | Open WebUI | Interface local para Ollama/LLMs com chat, documentos, tools e RAG. 151k stars. | 🟢 ATIVA | MIT |
| 88 | Mem0 | Camada de memória persistente para agentes. Series A funded. v2.0 redesign. | 🟢 ATIVA | Apache 2.0 |
| 89 | Zep | Memória conversacional e temporal para aplicações LLM. Abordagem com Graphiti/Konig. | 🟡 ATENÇÃO | ? |
| 90 | Letta | Agentes com memória persistente, inspirado no MemGPT. v0.30.30. | 🟢 ATIVA | MIT |
| 91 | LightRAG | RAG leve com grafo para relações entre entidades. 39k stars, EMNLP2025 paper. | 🟢 ATIVA | Apache 2.0 |
| 92 | GraphRAG | Pipeline de RAG baseado em grafo de conhecimento. Microsoft Research, v3.0 padrão indústria. | 🟢 ATIVA | MIT |
| 93 | txtai | Embeddings, busca semântica e workflows NLP. NeuML. All-in-one semantic search. | 🟢 ATIVA | Apache 2.0 |
| 94 | Haystack | Pipelines de busca/RAG para produção. deepset.ai. v3.0 major release. | 🟢 ATIVA | Apache 2.0 |
| 95 | Ragas | Avalia faithfulness, answer relevance e context recall de RAG. Reference-free evaluation. | 🟢 ATIVA | Apache 2.0 |
| 96 | DeepEval | Testes unitários e métricas para apps LLM. 17.8k stars. Now part of Confident AI. | 🟢 ATIVA | Apache 2.0 |
| 97 | Promptfoo | Testes, regressão e avaliação de prompts/modelos. Adquirido por OpenAI (Mar 2026). Ainda OSS. | 🟡 ATENÇÃO | MIT |
| 98 | Phoenix (Arize) | Observabilidade, tracing e avaliação de aplicações LLM. Arize AI. | 🟢 ATIVA | Elastic License 2.0 |
| 99 | Langfuse | Tracing, datasets, evals e analytics para LLM apps. v4 major release. | 🟢 ATIVA | MIT |
| 100 | Helicone | Logs, custos, latência e análise de chamadas LLM. Adquirido por Mintlify (Apr 2025). | ⬜ REMOVIDA | ? |
| 101 | OpenLLMetry | Observabilidade baseada em OpenTelemetry para LLMs. Traceloop. | 🟢 ATIVA | Apache 2.0 |

---

## 5. Bancos Vetoriais, Busca e Armazenamento Semântico

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 102 | Qdrant | Banco vetorial rápido em Rust, com filtros fortes e API limpa. 34k stars. | 🟢 ATIVA | Apache 2.0 |
| 103 | Milvus | Banco vetorial distribuído, bom para escala grande. Zilliz-backed, CNCF project. | 🟢 ATIVA | Apache 2.0 |
| 104 | Weaviate | Vector DB com schema, módulos e busca híbrida (texto + vetor). Apache 2.0. | 🟢 ATIVA | Apache 2.0 |
| 105 | Chroma | Simples para protótipos e apps RAG locais. 1.0.0 release Apr 2025. | 🟢 ATIVA | Apache 2.0 |
| 106 | pgvector | Extensão PostgreSQL para armazenar e buscar vetores. Melhor para quem já usa PG. | 🟢 ATIVA | Apache 2.0 |
| 107 | LanceDB | Banco vetorial baseado em formato colunar Lance. Serverless-first, multimodal. | 🟢 ATIVA | Apache 2.0 |
| 108 | Elasticsearch/OpenSearch | Busca textual, híbrida e vetorial. Industry standard para search + analytics. | 🟢 ATIVA | Apache 2.0 |
| 109 | Meilisearch | Busca rápida e simples por keyword. Typo-tolerant. Principalmente keyword, não vetor puro. | 🟡 ATENÇÃO | MIT |
| 110 | Typesense | Busca typo-tolerant e leve, alternativa ao Algolia. Mais keyword que vetor. | 🟡 ATENÇÃO | GPL |
| 111 | Vespa | Busca, ranking e serving em escala enterprise. Yahoo/Yahoo Japan. Overkill para projetos menores. | 🟡 ATENÇÃO | Apache 2.0 |
| 112 | Neo4j | Banco de grafos para relações, análise semântica e GraphRAG. | 🟢 ATIVA | GPL/Community |
| 113 | ArangoDB | Multi-model (documento, grafo, key-value) no mesmo banco. Não otimizado especificamente para vetores. | 🟡 ATENÇÃO | Apache 2.0 |

---

## 6. Scraping, Crawling, Busca Web e Automação de Navegador

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 114 | Crawl4AI | Crawler/scraper pensado para gerar Markdown/dados estruturados para LLM e agentes. #1 trending GitHub. | 🟢 ATIVA | MIT |
| 115 | Firecrawl | Crawling, scraping e extração estruturada para apps de IA. 176k stars. AGPL-3.0. | 🟢 ATIVA | AGPL-3.0 |
| 116 | browser-use | Permite agentes controlarem navegador com Playwright/LLM de forma autônoma. 108k+ stars. | 🟢 ATIVA | MIT |
| 117 | Stagehand | Automação browser com comandos naturais e Playwright. Graduou-se do Playwright para CDP-native. | 🟢 ATIVA | MIT |
| 118 | Scrapy | Framework Python clássico para scraping robusto e estruturado. Maduro desde 2008. | 🟢 ATIVA | BSD |
| 119 | Crawlee | Framework JS/TS para crawling e scraping moderno. Apify ecosystem. | 🟢 ATIVA | Apache 2.0 |
| 120 | Apache Nutch | Crawler web extensível e escalável baseado em Hadoop. Enterprise/batch. | 🟡 ATENÇÃO | Apache 2.0 |
| 121 | StormCrawler | Crawler distribuído baseado em Apache Storm. Java-based, requer infra Storm. Nicho. | 🟡 ATENÇÃO | Apache 2.0 |
| 122 | Playwright | Automação cross-browser (Chromium/Firefox/WebKit) para testes e scraping. Microsoft-backed. | 🟢 ATIVA | Apache 2.0 |
| 123 | Puppeteer | Controle de Chrome/Chromium via Node.js. Google-backed. 93k stars. | 🟢 ATIVA | Apache 2.0 |
| 124 | Selenium | Automação browser clássica e ampla, multi-language. Industry standard. | 🟢 ATIVA | Apache 2.0 |
| 125 | SearxNG | Motor de busca metasearch self-hosted e privado. 36k stars. Agrega resultados de múltiplas fontes. | 🟢 ATIVA | AGPL |
| 126 | YaCy | ⬜ REMOVIDO. Motor de busca distribuído/p2p. 3.3k stars, commits esparsos. Não viável. | ⬜ DEAD | GPL |
| 127 | ArchiveBox | Arquiva páginas web localmente para preservação. 28k stars. Markdown-native. | 🟢 ATIVA | MIT |
| 128 | Linkwarden | Gerenciador self-hosted de links e arquivos web com preservação. 19k stars. | 🟢 ATIVA | MIT |

---

## 7. Imagem, Vídeo, Animação, 3D e Edição

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 129 | ComfyUI | UI em nós para Stable Diffusion, Flux, ControlNet, vídeo e automações. Node-based, 100k+ stars. | 🟢 ATIVA | MIT |
| 130 | AUTOMATIC1111 | ⬜ LEGADO. WebUI popular para Stable Diffusion, mas último release Feb 2025. Sem Flux. Migração recomendada para Forge ou ComfyUI. | ⬜ LEGADO | AGPL |
| 131 | Stable Diffusion WebUI Forge | Fork otimizado do A1111 com melhor VRAM, Flux support, mesma interface. 15-min migration from A1111. | 🟢 ATIVA | AGPL |
| 132 | InvokeAI | Plataforma organizada para criação visual com IA. Community Edition desde fechamento comercial. Z-Image, FLUX, Wan 2.2. | 🟢 ATIVA | MIT |
| 133 | Fooocus | ⬜ REMOVIDO. Interface simples para SDXL, mas em "limited long-term support". Congelado desde 2023. | ⬜ DEAD | MIT |
| 134 | Krita AI Diffusion | Plugin para usar Stable Diffusion dentro do Krita (paint digital). Nicho: artistas digitais. | 🟡 ATENÇÃO | GPL |
| 135 | ControlNet | Controla pose, depth, edges e composição em difusão. Extension para SD UIs, não standalone. | 🟢 ATIVA | MIT |
| 136 | IP-Adapter | Usa imagem de referência para guiar geração em difusão. Extension, não standalone. | 🟢 ATIVA | MIT |
| 137 | InstantID | Preserva identidade facial em geração de imagens. Extension para SD UIs. | 🟢 ATIVA | MIT |
| 138 | AnimateDiff | Anima imagens/modelos Stable Diffusion. Extension para SD UIs. | 🟢 ATIVA | MIT |
| 139 | Open-Sora | Modelo/pipeline aberto para text-to-video/image-to-video. Menos proeminente que CogVideoX/Wan2GP. | 🟡 ATENÇÃO | MIT |
| 140 | CogVideoX | Modelo aberto para geração de vídeo por texto. Zhipu AI. | 🟢 ATIVA | MIT |
| 141 | Wan2GP | Implementações otimizadas para geração de vídeo local. Alibaba. Boa integração ComfyUI. | 🟢 ATIVA | MIT |
| 142 | LTX-Video | Modelo/pipeline aberto para vídeo generativo real-time pela Lightricks. | 🟢 ATIVA | MIT |
| 143 | Mochi | Modelo aberto de vídeo da Genmo. Text-to-video competitivo. | 🟢 ATIVA | MIT |
| 144 | FramePack | Pipeline focado em vídeo com menor consumo de VRAM. Frame interpolation, sub-categoria. | 🟡 ATENÇÃO | MIT |
| 145 | Blender | 3D, render, animação, VFX e pipeline visual. 2-year LTS support. Industry standard. | 🟢 ATIVA | GPL |
| 146 | Three.js | 3D no navegador com WebGL/WebGPU. Biblioteca para web. | 🟢 ATIVA | MIT |
| 147 | Manim | Geração programática de animações explicativas (matemática, educação). Nicho. | 🟡 ATENÇÃO | MIT |
| 148 | Remotion | Criação de vídeos com React/código. Programmatic video. | 🟡 ATENÇÃO | MIT |
| 149 | FFmpeg | Conversão, corte, filtros, encoding e automação de mídia. Standard indústria subjacente a todos os editores. | 🟢 ATIVA | LGPL |
| 150 | MoviePy | Edição de vídeo por Python. Essencialmente wrapper sobre FFmpeg. | 🟡 ATENÇÃO | MIT |
| 151 | Kdenlive | Editor de vídeo não-linear open source. Interface amigável. | 🟢 ATIVA | GPL |
| 152 | Shotcut | Editor open source multiplataforma baseado em MLT/FFmpeg. | 🟢 ATIVA | GPL |
| 153 | OpenShot | Editor simples para cortes, títulos e trilhas. Qt6 rewrite em v4.0. Histórico de estabilidade. | 🟡 ATENÇÃO | GPL |

---

## 8. Áudio, Voz, Música e Transcrição

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 154 | WhisperX | Transcrição com alinhamento e timestamps por palavra. Usa faster-whisper como backend. | 🟢 ATIVA | MIT |
| 155 | faster-whisper | Whisper otimizado com CTranslate2. Backend do WhisperX. Pode rodar standalone. | 🟢 ATIVA | MIT |
| 156 | whisper.cpp | Whisper local em C/C++, leve e rápido. 49.7k stars. GGUF, CPU/GPU/NPU. | 🟢 ATIVA | MIT |
| 157 | Piper | Text-to-speech local, leve e bom para automação. Otimizado para Raspberry Pi/low-resource. | 🟢 ATIVA | MIT |
| 158 | Coqui TTS | Toolkit TTS e clonagem de voz. Fork idiap após projeto original ser arquivado. Ecossistema fragmentado. | 🟡 ATENÇÃO | MIT |
| 159 | OpenVoice | Clonagem de voz com controle de estilo e multilingual. V2 Apr 2024, baixa atividade desde. | 🟡 ATENÇÃO | MIT |
| 160 | RVC | Conversão/clonagem de voz por modelos locais. Repo "in preparation", WebUI RVC-Boss é mais ativo. | 🟡 ATENÇÃO | MIT |
| 161 | Bark | ⬜ REMOVIDO. Geração de fala e efeitos vocais, mas abandonado desde 2023 (Suno pivotou). | ⬜ DEAD | MIT |
| 162 | AudioCraft/MusicGen | Geração de música/áudio por modelos Meta. Stable mas não desenvolvido desde 2023. | 🟡 ATENÇÃO | MIT |
| 163 | Amphion | Toolkit aberto para TTS, audio generation e voice conversion. OpenMMLab. Vevo2 Mar 2026. | 🟢 ATIVA | MIT |
| 164 | Demucs | ⬜ REMOVIDO. Separa voz, bateria, baixo e instrumentos, mas repositório Meta arquivado Jan 2025. Use demucs.rs. | ⬜ DEAD | MIT |
| 165 | Ultimate Vocal Remover | Interface prática para separar vocal/instrumental em áudio. 26k stars. Ativo. | 🟢 ATIVA | MIT |
| 166 | Audacity | Editor de áudio clássico e extensível. v4.0.0 Sep 2026. | 🟢 ATIVA | GPL |
| 167 | LMMS | DAW open source para produção musical. FL Studio alternative. 10.3k stars. | 🟡 ATENÇÃO | GPL |
| 168 | Ardour | Produção/mixagem de áudio profissional. DAW open source de nível enterprise. | 🟢 ATIVA | GPL |

---

## 9. Local LLM, Serving, Roteamento e Gateways

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 169 | Ollama | Roda e gerencia modelos locais com CLI/API simples. Mais popular runner local LLM. Usa llama.cpp internamente. | 🟢 ATIVA | MIT |
| 170 | llama.cpp | Inferência C/C++ para GGUF em CPU/GPU/NPU. Motor base do Ollama. 127.7k stars. | 🟢 ATIVA | MIT |
| 171 | vLLM | Serving de alta vazão para modelos grandes. PyTorch Foundation. 62.5k stars. | 🟢 ATIVA | Apache 2.0 |
| 172 | SGLang | Serving e structured generation performático. a16z-funded, PyTorch ecosystem. | 🟢 ATIVA | Apache 2.0 |
| 173 | Text Generation Inference | ⬜ REMOVIDO. Servidor da Hugging Face para LLMs, agora em maintenance mode desde Dec 2025. HF recomenda vLLM/SGLang. | ⬜ LEGADO | Apache 2.0 |
| 174 | LocalAI | Engine open-source compatível com APIs OpenAI/Anthropic/ElevenLabs para modelos locais em hardware próprio. | 🟢 ATIVA | MIT |
| 175 | LiteLLM | Proxy/roteador para múltiplos provedores e modelos. LLM gateway, não engine local. | 🟡 ATENÇÃO | MIT |
| 176 | Jan | App desktop open source para modelos locais. ChatGPT-replacement client, usa llama.cpp internamente. | 🟡 ATENÇÃO | MIT |
| 177 | GPT4All | ⬜ REMOVIDO. Interface e runtime para LLM local, mas último release Feb 2025. Nomic focus shifted. | ⬜ DEAD | MIT |
| 178 | OpenRouter | Gateway comercial para comparar modelos, não open source puro. | ⬜ REMOVIDA | Proprietary |
| 179 | Transformers | Biblioteca Hugging Face para modelos NLP/multimodais. Framework de definição, não serving engine. | 🟡 ATENÇÃO | Apache 2.0 |
| 180 | Sentence Transformers | Modelos de embedding e reranking. Não é LLM inference. | 🟡 ATENÇÃO | Apache 2.0 |

---

## 10. Automação, Low-Code, No-Code e Workflows

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 181 | n8n | Automação visual self-hosted com muitos conectores e code nodes. Fair-code license (Sustainable Use). | 🟢 ATIVA | Fair-code |
| 182 | Activepieces | Alternativa open source ao Zapier/Make. MIT license, community pieces ecosystem. | 🟢 ATIVA | MIT |
| 183 | Windmill | Workflows e apps internos a partir de scripts. Rust backend, AGPLv3. Alternative a Retool/Temporal. | 🟢 ATIVA | AGPLv3 |
| 184 | Trigger.dev | Jobs/eventos para apps TypeScript. Apache 2.0. AI/chat agent features. | 🟢 ATIVA | Apache 2.0 |
| 185 | Temporal | Orquestração resiliente de workflows distribuídos. MIT. Industry standard for durable execution. | 🟢 ATIVA | MIT |
| 186 | Kestra | Orquestração declarativa de workflows e pipelines. v2.0 major rewrite. Apache 2.0. | 🟢 ATIVA | Apache 2.0 |
| 187 | Apache Airflow | Orquestração clássica de DAGs para data pipelines. Apache 2.0. V2 EOL Apr 2026, migre para v3. | 🟢 ATIVA | Apache 2.0 |
| 188 | Dagster | Pipelines de dados com assets e tipagem. Apache 2.0. Data-asset-centric. | 🟢 ATIVA | Apache 2.0 |
| 189 | Prefect | Orquestração Python moderna para pipelines. v3.8.5. ControlFlow para AI workflows. | 🟢 ATIVA | Apache 2.0 |
| 190 | Dagger | Pipelines CI/CD como código, portáveis. Dev environment automation. Apache 2.0. | 🟢 ATIVA | Apache 2.0 |
| 191 | Flowise | ⬜ REMOVIDO. Builder visual para LangChain, arquivado Aug 2026 (code freeze Jul 29, EOL Aug 31). Fork obrigatório se necessário. | ⬜ DEAD | Apache 2.0 |
| 192 | Langflow | UI visual para LangChain/LangGraph, agentes e MCP servers. 154k stars. | 🟢 ATIVA | MIT |
| 193 | Dify | Plataforma de workflows agentic, knowledge pipelines e deploy para produção. 154k stars. | 🟢 ATIVA | Apache 2.0 |
| 194 | Typebot | Builder de chatbots e formulários conversacionais. Fair Source license (não OSI). CVE-2025-65098 HIGH. | 🟡 ATENÇÃO | Fair Source |
| 195 | Botpress CE | Plataforma de bots conversacionais. v12 community edition (2022-2023). v13+ comercial. | 🟡 ATENÇÃO | MIT |

---

## 11. UI/UX, Design, Frontend e App Builders

> ⚠️ Esta categoria é ampla. subdividir em: design tools, app builders, CMS/BaaS, e-commerce, UI primitives.

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 196 | Penpot | Design/prototipação open source colaborativo, alternativa ao Figma. MPL 2.0. MCP server integrado. | 🟢 ATIVA | MPL 2.0 |
| 197 | Appsmith | Builder open-source para dashboards, admin panels e apps internos conectados a APIs e bancos. | 🟢 ATIVA | Apache 2.0 |
| 198 | ToolJet | Builder open source para dashboards/admins com AI-native features. AGPL-3.0. | 🟢 ATIVA | AGPL-3.0 |
| 199 | Budibase | Low-code para apps internos. AI agents, self-hostable. | 🟢 ATIVA | GPL v3/MPL |
| 200 | NocoDB | Transforma banco SQL em interface tipo Airtable. Open source, 60k+ stars. | 🟢 ATIVA | MIT |
| 201 | Baserow | Alternativa self-hosted ao Airtable. Planilha-database hybrid. | 🟢 ATIVA | AGPL |
| 202 | Directus | API e admin sobre banco SQL existente. Headless CMS + AI assistant + MCP server. | 🟡 ATENÇÃO | MSCL (source-available) |
| 203 | Strapi | CMS Node.js extensível com ecossistema de plugins. 72k stars. | 🟡 ATENÇÃO | Source-available |
| 204 | Payload CMS | CMS TypeScript/Next.js moderno. Headless, API-first. | 🟢 ATIVA | MIT |
| 205 | TinaCMS | CMS baseado em Git/Markdown. Para projetos que usam Git como source of truth. | 🟡 ATENÇÃO | MIT |
| 206 | Supabase | Postgres, auth, storage, edge functions. Firebase alternative. 75k+ stars. | 🟢 ATIVA | MIT/Apache 2.0 |
| 207 | PocketBase | Backend Go em arquivo único com auth, DB e real-time. Pre-v1.0. | 🟡 ATENÇÃO | MIT |
| 208 | Hasura | GraphQL instantâneo sobre bancos PostgreSQL. Enterprise features. | 🟢 ATIVA | Apache 2.0 |
| 209 | PostGraphile | API GraphQL automática para Postgres. Menos ativo que Hasura. Nicho. | 🟡 ATENÇÃO | MIT |
| 210 | Medusa | Backend commerce modular open source. "Commerce platform for agents". 36k stars. | 🟢 ATIVA | MIT |
| 211 | Vendure | E-commerce headless em TypeScript. Menor comunidade que Medusa. | 🟡 ATENÇÃO | MIT |
| 212 | Saleor | Plataforma commerce GraphQL. Menor comunidade que Medusa. | 🟡 ATENÇÃO | MIT |
| 213 | GrapesJS | Editor visual web/HTML open source. Menos ativo, nicho. | 🟡 ATENÇÃO | MIT |
| 214 | shadcn/ui | Componentes React copiáveis para design system. Não é app builder — são UI primitives. | 🟢 ATIVA | MIT |
| 215 | Radix UI | Primitivos acessíveis para componentes React. Unstyled, headless. | 🟢 ATIVA | MIT |

---

## 12. Analytics, Observabilidade, Produto e Replay

> ⚠️ Sub-categorias distintas: web analytics (PostHog, Plausible, Umami, Matomo) ≠ infra observability (Grafana, Prometheus) ≠ BI (Metabase, Superset).

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 216 | PostHog | Analytics, feature flags, session replay e experiments em plataforma all-in-one. 39k stars. | 🟢 ATIVA | MIT |
| 217 | Matomo | Alternativa open source ao Google Analytics. Privacy-first. 21k stars. v6.0 beta. | 🟢 ATIVA | GPL v3 |
| 218 | Plausible | Analytics simples e privacy-friendly, sem cookies. v3.2.1. | 🟢 ATIVA | AGPLv3 |
| 219 | Umami | Analytics leve e self-hosted, privacy-first. 38k stars. | 🟢 ATIVA | MIT |
| 220 | Metabase | Dashboards e perguntas sobre banco sem fricção. BI/embedded analytics. 49k stars. | 🟢 ATIVA | AGPL |
| 221 | Apache Superset | BI open source robusto e corporativo. Apache Foundation. 74k stars. | 🟢 ATIVA | Apache 2.0 |
| 222 | Grafana | Dashboards para métricas, logs e traces. Observability standard. v13.3.0. | 🟢 ATIVA | AGPL |
| 223 | Prometheus | Coleta e consulta de métricas. CNCF. Industry standard para monitoring. | 🟢 ATIVA | Apache 2.0 |
| 224 | Loki | Agregação de logs no ecossistema Grafana. CNCF. | 🟢 ATIVA | Apache 2.0 |
| 225 | Tempo | Tracing distribuído para observabilidade de sistemas. CNCF. | 🟢 ATIVA | Apache 2.0 |
| 226 | OpenTelemetry Collector | Coleta e roteamento de métricas/logs/traces. CNCF standard. 160 releases. | 🟢 ATIVA | Apache 2.0 |
| 227 | SigNoz | Observabilidade open source baseada em OpenTelemetry. ClickHouse backend. 32k stars. | 🟢 ATIVA | Apache 2.0 |
| 228 | OpenObserve | Logs, métricas, traces e analytics. Observabilidade completa. | 🟢 ATIVA | Apache 2.0 |
| 229 | Sentry | Rastreamento de erros e performance. Industry standard error tracking. | 🟢 ATIVA | Apache 2.0 |
| 230 | Highlight.io | Replay, logs e erros para frontend/backend. Session replay. | 🟡 ATENÇÃO | ? |
| 231 | OpenReplay | Replay self-hosted de sessão de usuário. Menor comunidade que PostHog. | 🟡 ATENÇÃO | ? |

---

## 13. Produtividade, Colaboração, CRM, Suporte e Publicação

> ⚠️ Mistura scheduling, messaging, CRM, notes, file storage e social media. Sub-categorias recomendadas.

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 232 | Cal.com | Agendamento open source. MIT. Cal.diy para self-hosting. | 🟢 ATIVA | MIT |
| 233 | Documenso | Plataforma open-source de assinatura de documentos. Self-hosting. | 🟡 ATENÇÃO | ? |
| 234 | Plane | Alternativa open-source a Jira/Linear/ClickUp para tarefas e sprints. | 🟡 ATENÇÃO | ? |
| 235 | Mattermost | Chat corporativo self-hosted, alternativa ao Slack. Team Edition open source/MIT. | 🟢 ATIVA | MIT |
| 236 | Zulip | Chat organizado por tópicos/streams. Apache 2.0. | 🟢 ATIVA | Apache 2.0 |
| 237 | Rocket.Chat | Chat self-hosted com integrações. Alternativa ao Slack/Teams. | 🟢 ATIVA | MIT |
| 238 | Chatwoot | Atendimento, inbox, canais e CRM leve para suporte ao cliente. | 🟢 ATIVA | MIT |
| 239 | Twenty | CRM moderno open source voltado a times técnicos. Salesforce alternative. | 🟡 ATENÇÃO | MIT |
| 240 | Mautic | Automação de marketing e campanhas de email. Apache 2.0. | 🟡 ATENÇÃO | Apache 2.0 |
| 241 | Postiz | Agendamento/publicação em redes sociais. Baixa visibilidade. | 🟡 ATENÇÃO | ? |
| 242 | Mixpost | ⬜ REMOVIDO. Alternativa self-hosted para social media, mas provavelmente sem manutenção. | ⬜ DEAD | ? |
| 243 | AppFlowy | Alternativa open-source ao Notion. Workspace com docs e tasks. | 🟡 ATENÇÃO | MIT |
| 244 | AFFiNE | Workspace local-first para docs, canvas e notas com AI. Dual-license (MIT + source-available backend). | 🟡 ATENÇÃO | Dual-license |
| 245 | Logseq | Notas em grafo/outliner local-first. Second brain tool. | 🟢 ATIVA | MIT |
| 246 | Joplin | Notas markdown sincronizáveis. Evernote alternative. MIT license. | 🟢 ATIVA | MIT |
| 247 | Memos | Micro-notes self-hosted, estilo microblog pessoal. Markdown-native. | 🟡 ATENÇÃO | MIT |
| 248 | Outline | Wiki/documentação para equipes. Open source. | 🟡 ATENÇÃO | MIT |
| 249 | BookStack | Wiki simples e estruturada. MIT license. Estável. | 🟢 ATIVA | MIT |
| 250 | Wiki.js | Wiki moderna com múltiplos backends (Markdown, Git). Node.js. | 🟡 ATENÇÃO | MIT |
| 251 | Immich | Backup e gestão self-hosted de fotos e vídeos. Alternativa ao Google Photos. | 🟢 ATIVA | MIT |
| 252 | Nextcloud | Arquivos, calendário, contatos e apps self-hosted. OwnCloud fork. AGPLv3. | 🟢 ATIVA | AGPLv3 |

---

## 14. Infra, Deploy, Self-Hosting e DevOps

> Boa coesão. Sub-grupos: PaaS (Coolify, Dokploy, CapRover, Dokku), container mgmt (Portainer), proxy (Traefik, Caddy, Nginx), storage (MinIO), secrets (Vaultwarden), IAM (Keycloak, Zitadel).

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 253 | Coolify | PaaS self-hosted para deploy de apps, bancos e serviços em servidor próprio. Docker-based. | 🟢 ATIVA | MIT |
| 254 | Dokploy | Alternativa moderna para deploy self-hosted. Docker-based PaaS. | 🟢 ATIVA | MIT |
| 255 | CapRover | PaaS simples sobre Docker. Menos ativo que Coolify/Dokploy. | 🟡 ATENÇÃO | MIT |
| 256 | Dokku | "Herói caseiro" via Git/Docker. PaaS minimalista e maduro. | 🟢 ATIVA | MIT |
| 257 | Portainer CE | UI para gerenciar Docker/Swarm/Kubernetes. MIT license. | 🟢 ATIVA | MIT |
| 258 | Traefik | Proxy, ingress e certificados automáticos. Reverse proxy/load balancer. | 🟢 ATIVA | MIT |
| 259 | Caddy | Web server/proxy com HTTPS automático e config simples. | 🟢 ATIVA | MIT |
| 260 | Nginx Proxy Manager | Interface para proxy reverso e SSL. GUI para Nginx. | 🟢 ATIVA | MIT |
| 261 | MinIO | Object storage S3-compatible self-hosted. AGPLv3. | 🟢 ATIVA | AGPLv3 |
| 262 | Vaultwarden | Servidor compatível com Bitwarden para gerenciamento de senhas. MIT license. | 🟢 ATIVA | MIT |
| 263 | Keycloak | SSO, OAuth2, OIDC, SAML e gestão de identidade. CNCF. Industry standard IAM. | 🟢 ATIVA | Apache 2.0 |
| 264 | Zitadel | Alternativa moderna para identidade e autenticação. Ory-backed. MIT license. | 🟢 ATIVA | MIT |

---

## 15. Segurança, Auditoria e Hardening

> Excelente coesão. Todas as 12 ferramentas são de segurança. Sub-grupos: vulnerability scanning (Trivy, Grype, Syft, Nuclei), secrets detection (Gitleaks, TruffleHog), web security (ZAP), network security (Suricata, Wazuh), runtime security (Falco), policy enforcement (OPA, Kyverno).

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 265 | Trivy | Scanner de containers, IaC, deps e secrets. CNCF. Industry standard. | 🟢 ATIVA | Apache 2.0 |
| 266 | Grype | Scanner de CVEs em imagens e SBOMs. Apache 2.0. | 🟢 ATIVA | Apache 2.0 |
| 267 | Syft | Gera SBOM (Software Bill of Materials) de imagens/projetos. Apache 2.0. | 🟢 ATIVA | Apache 2.0 |
| 268 | Gitleaks | Detecta segredos (API keys, tokens) em repositórios Git. MIT license. | 🟢 ATIVA | MIT |
| 269 | TruffleHog | Busca secrets em repositórios com validação de comprometimento. MIT license. | 🟢 ATIVA | MIT |
| 270 | OWASP ZAP | Scanner DAST para aplicações web. OWASP. Industry standard para segurança de apps. | 🟢 ATIVA | Apache 2.0 |
| 271 | Nuclei | Scanner baseado em templates para vulnerabilidades. MIT license. Rápido. | 🟢 ATIVA | MIT |
| 272 | Wazuh | Monitoramento de segurança, logs e compliance (SIEM/XDR). GPL v2. | 🟢 ATIVA | GPL v2 |
| 273 | Suricata | Detecção e prevenção de intrusão de rede (IDS/IPS). GPL v2. | 🟢 ATIVA | GPL v2 |
| 274 | Falco | Detecção de comportamento suspeito em containers/K8s. CNCF. Apache 2.0. | 🟢 ATIVA | Apache 2.0 |
| 275 | Open Policy Agent | Regras de autorização/política para infra e apps. Policy-as-code. CNCF. Industry standard. | 🟢 ATIVA | Apache 2.0 |
| 276 | Kyverno | Policies Kubernetes declarativas. Apache 2.0. | 🟢 ATIVA | Apache 2.0 |

---

## 📋 Matriz de Decisão

| Coluna | Opções |
|--------|--------|
| **Status** | 🟢 ATIVA / 🟡 ATENÇÃO / ⬜ REMOVIDA |
| **Licença** | OSI (MIT/Apache/GPL) / Fair-code / Source-available / Proprietary |
| **Self-host** | ✅ Sim / ⚠️ Parcial / ❌ Cloud-only |
| **MCP** | ✅ Sim / ⚠️ Parcial / ❌ Não |
| **dev-Brain fit** | ✅ Alta / ⚠️ Média / ❌ Baixa |
| **Prioridade** | P1 (essencial) / P2 (alto) / P3 (médio) / P4 (baixo) |

### Prioridades recomendadas para dev-Brain:

**P1 — Essencial**: Ollama, llama.cpp, Qdrant, Chroma, pgvector, LangGraph, CrewAI, OpenHands, Aider, Cline, Continue, Docling, Marker, RAGFlow, LightRAG, GraphRAG, Langfuse, n8n, Activepieces, Windmill, Playwright, FFmpeg, whisper.cpp, Trivy, Semgrep, Gitleaks, Portainer, Coolify, Grafana, PostHog

**P2 — Alto**: Mastra, OpenAI Agents SDK, vLLM, SGLang, LocalAI, Haystack, AnythingLLM, Mem0, Letta, Crawl4AI, Firecrawl, browser-use, ComfyUI, InvokeAI, Langflow, Dify, Trigger.dev, Temporal, Kestra, Airflow, Supabase, Penpot, Mattermost, Zulip, Nextcloud, Immich

**P3 — Médio**: Agno, PydanticAI, smolagents, CAMEL-AI, DSPy, MCP tools, WhisperX, Amphion, Piper, mcp-scan, AnythingLLM, Memos, AppFlowy, Logseq, Joplin, BookStack, Forge, Stable Diffusion WebUI

**P4 — Baixo**: Ferramentas nicho, extensions, ou com sobreposição significativa com P1-P3

---

## ⬜ Ferramentas Removidas (Deprecadas/Abandonadas)

| # | Ferramenta | Motivo da Remoção |
|---|-----------|-------------------|
| 5 | AutoGen | Maintenance mode. MAF 1.0 é o successor oficial. |
| 6 | Semantic Kernel | Maintenance mode. MAF 1.0 é o successor oficial. |
| 13 | AutoGPT | Abandoned. Comunidade migrou para AutoGen/MAF. |
| 14 | BabyAGI | Inativo. Não há manutenção. |
| 18 | OpenAgents | Sem evidência de manutenção. |
| 25 | Roo Code | 4 stars. Fork do Cline, não viável. |
| 26 | Tabby | GitHub "Archived" badge. |
| 28 | Devika | 1 star. Explicitamente experimental. |
| 68 | MCPJam Inspector | Menos proeminente que MCP Inspector oficial. |
| 69 | AutoMCP | Sem evidência de manutenção. |
| 71 | MCP-SandboxScan | Acadêmico (arXiv), não produção. |
| 72 | AgentTrust | Nicho, parte do CAMEL-AI. |
| 73 | MCPSHIELD | Menos proeminente que mcp-scan. |
| 74 | MCP Pitfall Lab | Provavelmente acadêmico. |
| 83 | EasyOCR | Maintenance inactive (Snyk flag). |
| 100 | Helicone | Adquirido por Mintlify (Apr 2025). |
| 126 | YaCy | 3.3k stars, commits esparsos. |
| 130 | AUTOMATIC1111 | Último release Feb 2025. Sem Flux. Legado. |
| 133 | Fooocus | LTS bugfixes only desde 2023. |
| 161 | Bark | Abandonado desde 2023. Suno pivotou. |
| 164 | Demucs | Arquivado por Meta Jan 2025. |
| 173 | TGI | Maintenance mode desde Dec 2025. HF recomenda vLLM/SGLang. |
| 177 | GPT4All | Último release Feb 2025. Nomic focus shifted. |
| 178 | OpenRouter | Comercial, não open source. |
| 191 | Flowise | **ARCHIVED** Aug 2026. Code freeze Jul 29, EOL Aug 31. |
| 242 | Mixpost | Provavelmente dead. |

---

## ⚠️ Ferramentas com Licença Não-OSI

| # | Ferramenta | Licença | Tipo | Observação |
|---|-----------|---------|------|------------|
| 181 | n8n | Sustainable Use License | Fair-code | Não OSI. Pode usar, mas não "open source" puro. |
| 194 | Typebot | Functional Source License | Fair Source | Não OSI. CVE-2025-65098 HIGH. |
| 202 | Directus | MSCL | Source-available | Não OSI. |
| 203 | Strapi | Source-available | Source-available | Não OSI. |
| 244 | AFFiNE | Dual-license | MIT + source-available | Backend é source-available. |
| 130 | AUTOMATIC1111 | AGPL-3.0 | OSI | É OSS mas legada. |
| 115 | Firecrawl | AGPL-3.0 | OSI | É OSS mas self-hosted requer AGPL compliance. |

---

> **Última validação**: 2026-09-15
> **Fonte**: 5 agentes de pesquisa paralelos, websearch por ferramenta, verificação de repositórios GitHub
> **Próxima revisão recomendada**: 2026-12-15 (trimestral)
