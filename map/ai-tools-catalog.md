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
tools_removed: 21
tools_reviewed: true
---

# Catálogo de Ferramentas Open Source — Validado pelo Mercado

> **255 ferramentas ativas** em 15 categorias. Cada uma com **Resumo** explicando o que o repo faz.
> **21 ferramentas removidas** (irrelevantes ou substituídas por algo melhor).
> Validação de mercado: 2026-09-15.
>
> Legenda: 🟢 ATIVA · 🟡 ATENÇÃO · ⬜ REMOVIDA

---

## Legenda de Status

| Símbolo | Significado |
|---------|-------------|
| 🟢 | Manutenção ativa, última atualização < 6 meses |
| 🟡 | Ativa mas com ressalva: licença não-OSI, aquisição, baixa atividade |
| ⬜ | Irrelevante ou substituída por algo melhor — não usar em projetos novos |

---

## 1. Agentes, Frameworks e Orquestração

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 1 | LangGraph | Motor de orquestração para agentes com estado, ciclos, branches e controle de execução. Parte do ecossistema LangChain. | 🟢 ATIVA | MIT |
| 2 | LangChain | Plataforma base para construir chains, tools, RAG e agentes com LLMs. Ecossistema amplo de integrações. | 🟢 ATIVA | MIT |
| 3 | LlamaIndex | Indexação, recuperação e agentes sobre dados próprios. Conectores para bancos, APIs e documentos. | 🟡 ATENÇÃO | Apache 2.0 |
| 4 | CrewAI | Cria crews com papéis, tarefas e colaboração entre agentes. Cada agente tem função específica. | 🟢 ATIVA | MIT |
| 5 | AutoGen | Framework para orquestração de múltiplos agentes conversacionais que trocam mensagens e delegam tarefas entre si. Em maintenance mode desde 2025, substituído por MAF 1.0. | 🟡 ATENÇÃO | MIT |
| 6 | Semantic Kernel | Framework enterprise para orquestrar plugins, memória e integrações em .NET/Python/TypeScript. Em maintenance mode. | 🟡 ATENÇÃO | MIT |
| 7 | Agno | Framework leve para agentes com ferramentas, memória e suporte multimodal em Python. | 🟡 ATENÇÃO | Apache 2.0 |
| 8 | PydanticAI | Agentes Python com tipagem forte e validação de dados via Pydantic. | 🟢 ATIVA | MIT |
| 9 | Mastra | Framework TypeScript para agentes, workflows, memória e avaliação com workspace e sandbox. | 🟢 ATIVA | MIT |
| 10 | OpenAI Agents SDK | SDK oficial da OpenAI para construir agentes com handoffs, tracing, tools e workflows. | 🟢 ATIVA | MIT |
| 11 | smolagents | Framework minimalista da Hugging Face para agentes com execução de código Python e ferramentas. | 🟢 ATIVA | Apache 2.0 |
| 12 | MetaGPT | Simula equipe de software com papéis (PM, arquiteto, engenheiro, QA) para automatizar desenvolvimento. | 🟡 ATENÇÃO | MIT |
| 13 | AutoGPT | Agente autônomo que quebra um objetivo em subtasks e executa em loop usando ferramentas e internet. Pioneiro do padrão. Evoluiu com AutoGPT Forge. | 🟡 ATENÇÃO | MIT |
| 14 | BabyAGI | Sistema que cria, prioriza e executa tarefas automaticamente com base em um objetivo. Evoluiu para framework de agentes funcionais. | 🟡 ATENÇÃO | MIT |
| 15 | SuperAGI | Plataforma para agentes autônomos com UI e ferramentas. Comunidade moderada. | 🟡 ATENÇÃO | MIT |
| 16 | CAMEL-AI | Framework para simulações, role-playing e colaboração entre agentes com research acadêmico (ICLR 2026). | 🟢 ATIVA | MIT |
| 17 | Langroid | Framework Python para agentes conversacionais com foco em uso de LLMs locais e tool use. | 🟡 ATENÇÃO | MIT |
| 18 | OpenAgents | Plataforma de colaboração para agentes de IA. Workspace unificada onde agentes compartilham arquivos, browser e contexto. 4k stars, 86 releases ativos. | 🟢 ATIVA | Apache 2.0 |
| 19 | Haystack Agents | Pipelines de busca, RAG e agentes para produção, mantidos pela deepset.ai. Mais focado em RAG que orquestração pura. | 🟢 ATIVA | Apache 2.0 |
| 20 | DSPy | Otimiza prompts e pipelines LLM tratando-os como programas, não como texto markdown. Stanford/NLP. | 🟢 ATIVA | Apache 2.0 |

---

## 2. Coding Agents, Engenharia de Código e dev-Brain

| #   | Ferramenta          | Resumo                                                                                                                       | Status        | Licença    |
| --- | ------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ------------- | ---------- |
| 21  | OpenHands           | Agente open source para editar código, executar testes e completar tarefas em repositórios com sandbox isolado. Top-tier.    | 🟢 ATIVA      | MIT        |
| 22  | Aider               | Edita código via terminal com contexto de arquivos e Git. Rápido e barato por feature.                                       | 🟢 ATIVA      | MIT        |
| 23  | Continue.dev        | Assistente open source para VS Code/JetBrains que usa modelos locais ou remotos para completar código.                       | 🟢 ATIVA      | MIT        |
| 26  | Tabby               | Autocomplete open source self-hosted para código. GitHub marca como Archived.                                                | ⬜ IRRELEVANTE | Apache 2.0 |
| 27  | Plandex             | Planeja e aplica mudanças grandes em codebases via terminal. Go-based. Emergente.                                            | 🟡 ATENÇÃO    | Apache 2.0 |
| 28  | Devika              | Agente experimental para criar apps a partir de objetivos. 1 star, explicitamente early-stage.                               | ⬜ IRRELEVANTE | MIT        |
| 29  | Goose               | Agente open source para automação de tarefas dev e tarefas locais. MCP-native, Linux Foundation/AAIF.                        | 🟢 ATIVA      | Apache 2.0 |
| 30  | OpenCode            | Alternativa CLI/terminal para fluxo de código com LLM. 14k+ commits.                                                         | 🟢 ATIVA      | MIT        |
| 31  | Repomix             | Empacota repositório inteiro em um arquivo otimizado para contexto de LLM.                                                   | 🟢 ATIVA      | MIT        |
| 32  | gitingest           | Transforma repositórios Git em texto ingerível por IA para análise de código.                                                | 🟡 ATENÇÃO    | MIT        |
| 33  | Graphify            | Gera grafo de dependências e visualização de código para entender estrutura de repositórios.                                 | 🟢 ATIVA      | MIT        |
| 34  | Sourcebot           | Busca self-hosted em repositórios para contexto, auditoria e análise de código.                                              | 🟡 ATENÇÃO    | MIT        |
| 35  | Semgrep             | SAST rápido com regras customizáveis para encontrar bugs e padrões de segurança no código. $193M funding.                    | 🟢 ATIVA      | AGPL       |
| 36  | SonarQube Community | Análise de qualidade de código: métricas, bugs, code smells e cobertura. Community Build ativo.                              | 🟢 ATIVA      | LGPL       |
| 37  | Ruff                | Linter e formatter Python extremamente rápido. Substitui flake8 + black combinados.                                          | 🟢 ATIVA      | MIT        |
| 38  | Biome               | Formatter e linter para JS/TS com 500 regras. Alternativa moderna e rápida ao ESLint+Prettier.                               | 🟢 ATIVA      | MIT        |
| 39  | ESLint              | Linter padrão de fato para JavaScript/TypeScript. Regras customizáveis.                                                      | 🟢 ATIVA      | MIT        |
| 40  | Prettier            | Formatação automática de código para eliminar debates de estilo.                                                             | 🟢 ATIVA      | MIT        |
| 41  | Vitest              | Test runner moderno para Vite/JS/TS com suporte nativo a ESM e jest compatibility.                                           | 🟢 ATIVA      | MIT        |
| 42  | Playwright          | Automação cross-browser para testes E2E e scraping. Suporta Chromium, Firefox e WebKit.                                      | 🟢 ATIVA      | Apache 2.0 |
| 43  | Cypress             | Testes end-to-end com foco em frontend e recarga automática.                                                                 | 🟢 ATIVA      | MIT        |
| 44  | Storybook           | Ambiente para desenvolver, documentar e testar componentes UI isoladamente.                                                  | 🟢 ATIVA      | MIT        |
| 45  | Testcontainers      | Sobe bancos, filas e serviços reais em containers temporários para testes de integração.                                     | 🟢 ATIVA      | Apache 2.0 |
| 46  | Stryker             | Testa a qualidade dos testes por mutação de código. Se o teste não quebra com mudança, o teste é fraco.                      | 🟢 ATIVA      | MIT        |
| 47  | CodeQL              | Análise semântica de código para encontrar vulnerabilidades via queries declarativas. GitHub-maintained.                     | 🟢 ATIVA      | Apache 2.0 |

---

## 3. MCP, Plugins, Skills e Servidores de Ferramenta

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 49 | modelcontextprotocol/servers | Coleção oficial de servidores MCP que dão acesso a arquivos, Git, GitHub, PostgreSQL, Slack, etc. para agentes. | 🟢 ATIVA | MIT |
| 50 | Filesystem MCP | Dá acesso controlado a arquivos e diretórios locais para agentes lerem e escreverem. | 🟢 ATIVA | MIT |
| 51 | Git MCP | Permite operações Git (commit, diff, branch, push) para agentes executarem via MCP. | 🟢 ATIVA | MIT |
| 52 | GitHub MCP | Integra issues, PRs, repositórios e workflows do GitHub para agentes consultarem e manipulrem. | 🟢 ATIVA | MIT |
| 53 | Postgres MCP | Permite agentes consultarem e manipularem bancos PostgreSQL via comandos naturais. | 🟡 ATENÇÃO | MIT |
| 54 | SQLite MCP | Acesso leve a bancos SQLite locais para agentes lerem e escreverem dados estruturados. | 🟡 ATENÇÃO | MIT |
| 55 | Slack MCP | Integra canais, mensagens e busca do Slack para agentes enviarem e lerem mensagens. | 🟢 ATIVA | MIT |
| 56 | Google Drive MCP | Permite agentes buscarem e lerem documentos no Google Drive. | 🟡 ATENÇÃO | MIT |
| 57 | Puppeteer MCP | Controle de navegador Chrome/Chromium via Puppeteer para agentes interagirem com páginas. | 🟡 ATENÇÃO | MIT |
| 58 | Playwright MCP | Automação browser robusta para agentes. Microsoft oficial. Mais preferido que Puppeteer MCP. | 🟢 ATIVA | Apache 2.0 |
| 59 | Fetch MCP | Faz requisições HTTP e retorna conteúdo de URLs para agentes usarem como contexto. | 🟡 ATENÇÃO | MIT |
| 60 | Brave Search MCP | Busca web via Brave Search para agentes obterem informações atualizadas. | 🟢 ATIVA | MIT |
| 61 | Memory MCP | Memória persistente simples para agentes lembrarem de informações entre sessões. | 🟢 ATIVA | MIT |
| 62 | Sequential Thinking MCP | Ferramenta que decompõe problemas passo a passo para raciocínio estruturado de agentes. | 🟢 ATIVA | MIT |
| 63 | Context7 | Busca documentação atualizada de libs/frameworks para agentes obterem informações de API em tempo real. | 🟢 ATIVA | MIT |
| 64 | Smithery | Diretório e instalador de servidores MCP. Facilita descobrir e conectar MCP servers. | 🟡 ATENÇÃO | ? |
| 65 | MCP.so | Catálogo comunitário de servidores MCP para descobrir ferramentas disponíveis. | 🟡 ATENÇÃO | ? |
| 66 | Glama MCP Directory | Maior registry de MCP servers (72k+). Busca e descoberta de ferramentas para agentes. | 🟢 ATIVA | MIT |
| 67 | MCP Inspector | Ferramenta de debug para testar e inspecionar servidores MCP localmente antes de usar em produção. | 🟢 ATIVA | MIT |
| 68 | MCPJam Inspector | Inspeção de tools, prompts, resources e OAuth para MCP servers. Menos proeminente que o oficial. | ⬜ IRRELEVANTE | ? |
| 69 | AutoMCP | Gera servidores MCP automaticamente a partir de specs OpenAPI. Sem evidência de manutenção. | ⬜ IRRELEVANTE | ? |
| 70 | mcp-scan | Scanner que avalia riscos de segurança em servidores MCP antes de instalar. | 🟢 ATIVA | MIT |
| 71 | MCP-SandboxScan | Framework de pesquisa para executar ferramentas MCP em sandbox WASM e auditar exposições de segurança. Acadêmico. | ⬜ IRRELEVANTE | ? |
| 72 | AgentTrust | Framework de confiança e identidade para agentes. Intercepta chamadas de ferramentas e classifica risco. | 🟡 ATENÇÃO | ? |
| 73 | MCPSHIELD | Taxonomia e framework de defesa para o ecossistema MCP. Menos proeminente que mcp-scan. | 🟡 ATENÇÃO | ? |
| 74 | MCP Pitfall Lab | Laboratório para testar ataques e más práticas no protocolo MCP. Provavelmente acadêmico. | ⬜ IRRELEVANTE | ? |

---

## 4. RAG, OCR, Documentos, Memória e Knowledge Base

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 75 | Docling | Converte PDF, DOCX, PPTX e imagens para estrutura rica e pronta para RAG. Preserva hierarquia e tabelas. IBM/LF AI. | 🟢 ATIVA | Apache 2.0 |
| 76 | Marker | Converte PDF para Markdown preservando layout. Usa OCR para documentos escaneados. | 🟢 ATIVA | MIT |
| 77 | MinerU | Extração estruturada de PDFs científicos e documentais com modelo VLM + OCR. | 🟢 ATIVA | MinerU License |
| 78 | Unstructured | Ingestão de documentos (PDF, HTML, DOCX, e-mails) para pipelines de dados e RAG. | 🟢 ATIVA | Apache 2.0 |
| 79 | Apache Tika | Extrai texto e metadados de centenas de formatos de arquivo. Java-based, padrão Apache. | 🟢 ATIVA | Apache 2.0 |
| 80 | Tesseract OCR | OCR clássico e maduro. Suporta múltiplos idiomas. Baseline de referência para reconhecimento de texto. | 🟢 ATIVA | Apache 2.0 |
| 81 | PaddleOCR | OCR moderno multilíngue com análise de layout. PP-OCRv6, SOTA em múltiplos benchmarks. | 🟢 ATIVA | Apache 2.0 |
| 82 | Surya OCR | OCR e análise de layout para documentos complexos com modelo VLM de 650M parâmetros. | 🟢 ATIVA | MIT |
| 83 | EasyOCR | OCR Python simples para múltiplos idiomas. Manutenção inativa (Snyk flag). Substituído por Marker/Surya/PaddleOCR. | ⬜ IRRELEVANTE | MIT |
| 84 | RAGFlow | Plataforma open source para RAG com parsing, chunking, recuperação e UI. 90k+ stars. | 🟢 ATIVA | AGPL |
| 85 | AnythingLLM | Chat com documentos próprios, workspaces e modelos locais ou cloud. Local-first. | 🟢 ATIVA | MIT |
| 86 | Khoj | Assistente pessoal que busca em notas, documentos e web. Cloud deprecated, agora self-hosted only. | 🟡 ATENÇÃO | AGPL |
| 87 | Open WebUI | Interface web para Ollama/LLMs com chat, upload de documentos, tools e RAG. 151k stars. | 🟢 ATIVA | MIT |
| 88 | Mem0 | Camada de memória persistente para agentes. Permite lembrar informações do usuário entre sessões. | 🟢 ATIVA | Apache 2.0 |
| 89 | Zep | Memória conversacional e temporal para aplicações LLM. Abordagem com grafo de conhecimento. | 🟡 ATENÇÃO | ? |
| 90 | Letta | Agentes com memória persistente inspirado no MemGPT. Mantém contexto entre interações. | 🟢 ATIVA | MIT |
| 91 | LightRAG | RAG leve com grafo de relações entre entidades. Melhora recuperação comparado a chunking simples. | 🟢 ATIVA | Apache 2.0 |
| 92 | GraphRAG | Pipeline de RAG baseado em grafo de conhecimento. Microsoft Research. Melhora respostas com contexto estruturado. | 🟢 ATIVA | MIT |
| 93 | txtai | Busca semântica, embeddings e workflows NLP tudo-em-um. NeuML. | 🟢 ATIVA | Apache 2.0 |
| 94 | Haystack | Pipelines de busca, RAG e agentes para produção. deepset.ai. v3 major release. | 🟢 ATIVA | Apache 2.0 |
| 95 | Ragas | Avalia qualidade de RAG: faithfulness, relevância da resposta e recall de contexto. | 🟢 ATIVA | Apache 2.0 |
| 96 | DeepEval | Testes unitários e métricas para aplicações LLM. Avaliação automatizada de qualidade. | 🟢 ATIVA | Apache 2.0 |
| 97 | Promptfoo | Testa e compara prompts e modelos com regressão. Adquirido por OpenAI (Mar 2026). Ainda mantido como OSS. | 🟡 ATENÇÃO | MIT |
| 98 | Phoenix (Arize) | Observabilidade, tracing e avaliação de aplicações LLM. Experimentação e debugging. | 🟢 ATIVA | Elastic License |
| 99 | Langfuse | Tracing, datasets, evals e analytics para aplicações LLM em produção. v4 major release. | 🟢 ATIVA | MIT |
| 100 | Helicone | Logs, custos, latência e análise de chamadas LLM para debugging. Adquirido por Mintlify. | ⬜ IRRELEVANTE | ? |
| 101 | OpenLLMetry | Observabilidade de LLMs baseada em OpenTelemetry. Métricas, traces e logs padronizados. | 🟢 ATIVA | Apache 2.0 |

---

## 5. Bancos Vetoriais, Busca e Armazenamento Semântico

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 102 | Qdrant | Banco vetorial rápido em Rust com filtros ricos e API limpa. Para busca semântica de alta performance. | 🟢 ATIVA | Apache 2.0 |
| 103 | Milvus | Banco vetorial distribuído para escala grande. Zilliz-backed, CNCF project. | 🟢 ATIVA | Apache 2.0 |
| 104 | Weaviate | Banco vetorial com schema e busca híbrida (texto + vetor). Módulos extensíveis. | 🟢 ATIVA | Apache 2.0 |
| 105 | Chroma | Banco vetorial simples para protótipos e apps RAG locais. 1.0.0 released. | 🟢 ATIVA | Apache 2.0 |
| 106 | pgvector | Extensão PostgreSQL para armazenar e buscar vetores de embedding. Melhor para quem já usa PG. | 🟢 ATIVA | Apache 2.0 |
| 107 | LanceDB | Banco vetorial baseado em formato colunar Lance. Serverless-first, multimodal. | 🟢 ATIVA | Apache 2.0 |
| 108 | Elasticsearch/OpenSearch | Busca textual, híbrida e vetorial. Industry standard para search analytics. | 🟢 ATIVA | Apache 2.0 |
| 109 | Meilisearch | Motor de busca rápido por keyword com typo-tolerance. Não é vetor puro, mas tem busca híbrida. | 🟡 ATENÇÃO | MIT |
| 110 | Typesense | Motor de busca typo-tolerant e leve. Alternativa self-hosted ao Algolia. | 🟡 ATENÇÃO | GPL |
| 111 | Vespa | Motor de busca, ranking e serving em escala enterprise. Yahoo/Yahoo Japan. | 🟡 ATENÇÃO | Apache 2.0 |
| 112 | Neo4j | Banco de grafos para relações entre entidades. Base para GraphRAG e análise semântica. | 🟢 ATIVA | GPL/Community |
| 113 | ArangoDB | Banco multi-model que combina documento, grafo e key-value no mesmo sistema. | 🟡 ATENÇÃO | Apache 2.0 |

---

## 6. Scraping, Crawling, Busca Web e Automação de Navegador

| #   | Ferramenta   | Resumo                                                                                     | Status        | Licença    |
| --- | ------------ | ------------------------------------------------------------------------------------------ | ------------- | ---------- |
| 114 | Crawl4AI     | Crawler open-source otimizado para gerar Markdown e dados estruturados para LLM e agentes. | 🟢 ATIVA      | MIT        |
| 115 | Firecrawl    | Crawling e scraping que extrai dados estruturados de páginas web para apps de IA.          | 🟢 ATIVA      | AGPL-3.0   |
| 116 | browser-use  | Permite agentes controlarem navegador de forma autônoma com Playwright e LLM.              | 🟢 ATIVA      | MIT        |
| 117 | Stagehand    | Automação browser com comandos naturais em linguagem humana sobre Playwright.              | 🟢 ATIVA      | MIT        |
| 118 | Scrapy       | Framework Python clássico para crawling e scraping robusto e estruturado.                  | 🟢 ATIVA      | BSD        |
| 119 | Crawlee      | Framework JS/TS para crawling e scraping moderno. Apify ecosystem.                         | 🟢 ATIVA      | Apache 2.0 |
| 120 | Apache Nutch | Crawler web extensível e escalável baseado em Hadoop para processamento distribuído.       | 🟡 ATENÇÃO    | Apache 2.0 |
| 121 | StormCrawler | Crawler distribuído baseado em Apache Storm para processamento em Java.                    | 🟡 ATENÇÃO    | Apache 2.0 |
| 122 | Playwright   | Automação cross-browser para testes E2E e scraping. Chromium, Firefox, WebKit.             | 🟢 ATIVA      | Apache 2.0 |
| 123 | Puppeteer    | Controle de Chrome/Chromium via Node.js para automação de navegador.                       | 🟢 ATIVA      | Apache 2.0 |
| 124 | Selenium     | Automação browser clássica multi-language para testes e scraping. Industry standard.       | 🟢 ATIVA      | Apache 2.0 |
| 125 | SearxNG      | Motor de busca metasearch self-hosted que agrega resultados de múltiplas fontes. Privado.  | 🟢 ATIVA      | AGPL       |
| 126 | YaCy         | Motor de busca distribuído/p2p. Pouca atividade.                                           | ⬜ IRRELEVANTE | GPL        |
| 127 | ArchiveBox   | Arquiva páginas web localmente para preservação offline com busca. Markdown-native.        | 🟢 ATIVA      | MIT        |
| 128 | Linkwarden   | Gerenciador self-hosted de links e arquivos web com preservação e busca.                   | 🟢 ATIVA      | MIT        |

---

## 7. Imagem, Vídeo, Animação, 3D e Edição

| #   | Ferramenta                   | Resumo                                                                                                                                            | Status        | Licença |
| --- | ---------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- | ------------- | ------- |
| 129 | ComfyUI                      | Interface em nós para fluxos de geração de imagem/vídeo com Stable Diffusion, Flux, ControlNet. Pipeline visual.                                  | 🟢 ATIVA      | MIT     |
| 130 | AUTOMATIC1111                | Interface web para Stable Diffusion que popularizou geração local. Último release Feb 2025. Sem suporte a Flux. Substituído por Forge ou ComfyUI. | ⬜ SUBSTITUÍDO | AGPL    |
| 131 | Stable Diffusion WebUI Forge | Fork otimizado do A1111 com melhor gerenciamento de VRAM, suporte a Flux e mesma interface.                                                       | 🟢 ATIVA      | AGPL    |
| 132 | InvokeAI                     | Plataforma para criação visual com IA. Interface organizada com suporte a Flux, Wan 2.2, Qwen Image.                                              | 🟢 ATIVA      | MIT     |
| 133 | Fooocus                      | Interface simples para SDXL com resultados rápidos. Em LTS desde 2023. Substituído por InvokeAI ou ComfyUI.                                       | ⬜ SUBSTITUÍDO | MIT     |
| 134 | Krita AI Diffusion           | Plugin para usar Stable Diffusion dentro do Krita (paint digital) para artistas.                                                                  | 🟡 ATENÇÃO    | GPL     |
| 135 | ControlNet                   | Controla pose, depth, edges e composição em geração por difusão. Extension para SD UIs.                                                           | 🟢 ATIVA      | MIT     |
| 136 | IP-Adapter                   | Usa imagem de referência para guiar estilo e composição em modelos de difusão. Extension.                                                         | 🟢 ATIVA      | MIT     |
| 137 | InstantID                    | Preserva identidade facial em geração de imagens. Extension para SD UIs.                                                                          | 🟢 ATIVA      | MIT     |
| 138 | AnimateDiff                  | Anima imagens geradas por modelos Stable Diffusion. Extension para SD UIs.                                                                        | 🟢 ATIVA      | MIT     |
| 139 | Open-Sora                    | Modelo/pipeline open-source para text-to-video e image-to-video. Menos proeminente que CogVideoX/Wan2GP.                                          | 🟡 ATENÇÃO    | MIT     |
| 140 | CogVideoX                    | Modelo open-source para geração de vídeo a partir de texto. Zhipu AI.                                                                             | 🟢 ATIVA      | MIT     |
| 141 | Wan2GP                       | Implementações otimizadas para geração de vídeo local. Alibaba.                                                                                   | 🟢 ATIVA      | MIT     |
| 142 | LTX-Video                    | Modelo para vídeo generativo real-time com DiT. Lightricks.                                                                                       | 🟢 ATIVA      | MIT     |
| 143 | Mochi                        | Modelo open-source de text-to-video da Genmo.                                                                                                     | 🟢 ATIVA      | MIT     |
| 144 | FramePack                    | Pipeline para geração de vídeo com menor consumo de VRAM.                                                                                         | 🟡 ATENÇÃO    | MIT     |
| 145 | Blender                      | Suíte completa para 3D, render, animação, VFX e pipeline visual. Industry standard.                                                               | 🟢 ATIVA      | GPL     |
| 146 | Three.js                     | Biblioteca para renderizar 3D no navegador com WebGL/WebGPU.                                                                                      | 🟢 ATIVA      | MIT     |
| 147 | Manim                        | Geração programática de animações explicativas, geralmente matemáticas.                                                                           | 🟡 ATENÇÃO    | MIT     |
| 148 | Remotion                     | Criação de vídeos programáticos usando React. Code-driven video.                                                                                  | 🟡 ATENÇÃO    | MIT     |
| 149 | FFmpeg                       | Ferramenta padrão para conversão, corte, filtros e encoding de vídeo/audio. Subjacente a todos os editores.                                       | 🟢 ATIVA      | LGPL    |
| 150 | MoviePy                      | Edição de vídeo por Python. Wrapper sobre FFmpeg.                                                                                                 | 🟡 ATENÇÃO    | MIT     |
| 151 | Kdenlive                     | Editor de vídeo não-linear open source com interface amigável.                                                                                    | 🟢 ATIVA      | GPL     |
| 152 | Shotcut                      | Editor de vídeo open source multiplataforma baseado em MLT/FFmpeg.                                                                                | 🟢 ATIVA      | GPL     |
| 153 | OpenShot                     | Editor de vídeo simples para cortes, títulos e trilhas. Qt6 rewrite em v4.0.                                                                      | 🟡 ATENÇÃO    | GPL     |

---

## 8. Áudio, Voz, Música e Transcrição

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 154 | WhisperX | Transcrição de áudio com alinhamento e timestamps por palavra. Baseado em Whisper. | 🟢 ATIVA | MIT |
| 155 | faster-whisper | Otimização de Whisper com CTranslate2 para inferência mais rápida. Backend do WhisperX. | 🟢 ATIVA | MIT |
| 156 | whisper.cpp | Whisper compilado em C/C++ para rodar localmente sem dependências Python. Leve e rápido. | 🟢 ATIVA | MIT |
| 157 | Piper | Text-to-speech local e leve. Otimizado para baixo consumo (Raspberry Pi). | 🟢 ATIVA | MIT |
| 158 | Coqui TTS | Toolkit de text-to-speech e clonagem de voz. Fork idiap após projeto original ser arquivado. | 🟡 ATENÇÃO | MIT |
| 159 | OpenVoice | Clonagem de voz a partir de áudio de referência com controle de estilo. V2 lançado 2024. | 🟡 ATENÇÃO | MIT |
| 160 | RVC | Conversão de voz entre falantes usando modelos de referência. | 🟡 ATENÇÃO | MIT |
| 161 | Bark | Gerava fala e efeitos vocais a partir de texto. Abandonado desde 2023 quando Suno pivotou. | ⬜ SUBSTITUÍDO | MIT |
| 162 | AudioCraft/MusicGen | Geração de música e áudio a partir de descrições textuais. Meta. Stable mas não atualizado desde 2023. | 🟡 ATENÇÃO | MIT |
| 163 | Amphion | Toolkit para TTS, geração de áudio e clonagem de voz. OpenMMLab. Inclui Vevo2 e DualCodec. | 🟢 ATIVA | MIT |
| 164 | Demucs | Separa áudio em fontes individuais (voz, bateria, baixo, instrumentos). Repositório Meta arquivado. Use demucs.rs. | ⬜ SUBSTITUÍDO | MIT |
| 165 | Ultimate Vocal Remover | Interface para separar vocal e instrumental de músicas. 26k stars. Ativo. | 🟢 ATIVA | MIT |
| 166 | Audacity | Editor de áudio clássico. Gravação, edição, efeitos. v4.0.0. | 🟢 ATIVA | GPL |
| 167 | LMMS | DAW open source para produção musical. Alternativa ao FL Studio. | 🟡 ATENÇÃO | GPL |
| 168 | Ardour | DAW profissional open source para gravação, mixagem e masterização de áudio. | 🟢 ATIVA | GPL |

---

## 9. Local LLM, Serving, Roteamento e Gateways

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 169 | Ollama | Roda e gerencia modelos LLM localmente com CLI simples. A interface mais popular para uso pessoal de LLMs locais. | 🟢 ATIVA | MIT |
| 170 | llama.cpp | Motor de inferência GGUF em C/C++ para rodar modelos LLM em CPU/GPU/NPU sem dependências Python. | 🟢 ATIVA | MIT |
| 171 | vLLM | Serving de alta vazão para modelos LLM grandes. Otimizado para geração em produção. | 🟢 ATIVA | Apache 2.0 |
| 172 | SGLang | Serving e structured generation performático para LLMs. Dia-zero para novos modelos. | 🟢 ATIVA | Apache 2.0 |
| 173 | Text Generation Inference | Servidor para deploy de modelos LLM da Hugging Face. Em maintenance mode desde Dec 2025. HF recomenda vLLM/SGLang. | ⬜ SUBSTITUÍDO | Apache 2.0 |
| 174 | LocalAI | Engine que oferece API compatível com OpenAI para rodar modelos diversos localmente em hardware próprio. | 🟢 ATIVA | MIT |
| 175 | LiteLLM | Roteador/proxy que direciona chamadas LLM para múltiplos provedores com um ponto de acesso. | 🟡 ATENÇÃO | MIT |
| 176 | Jan | App desktop para rodar LLMs localmente com interface tipo ChatGPT. | 🟡 ATENÇÃO | MIT |
| 177 | GPT4All | App para rodar LLMs localmente com modelos quantizados. Último release Feb 2025. | ⬜ SUBSTITUÍDO | MIT |
| 178 | OpenRouter | Gateway comercial para acessar múltiplos modelos LLM via API. Não é open source. | ⬜ PROPRIETÁRIO | Proprietary |
| 179 | Transformers | Biblioteca para definir, treinar e usar modelos de IA (NLP, visão, áudio). Framework base do ecossistema HF. | 🟡 ATENÇÃO | Apache 2.0 |
| 180 | Sentence Transformers | Gera embeddings e faz reranking de textos. Para busca semântica e similaridade. | 🟡 ATENÇÃO | Apache 2.0 |

---

## 10. Automação, Low-Code, No-Code e Workflows

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 181 | n8n | Automação visual com nodes para integrar serviços e APIs. Self-hosted. Fair-code license. | 🟢 ATIVA | Fair-code |
| 182 | Activepieces | Alternativa open source ao Zapier/Make para automação de workflows com conectores prontos. | 🟢 ATIVA | MIT |
| 183 | Windmill | Plataforma para criar workflows e apps internos a partir de scripts. Rust backend. | 🟢 ATIVA | AGPLv3 |
| 184 | Trigger.dev | Jobs e eventos para aplicações TypeScript. Fila de tarefas assíncronas. | 🟢 ATIVA | Apache 2.0 |
| 185 | Temporal | Orquestração resiliente de workflows distribuídos. Garante que tarefas executem mesmo com falhas. | 🟢 ATIVA | MIT |
| 186 | Kestra | Orquestração declarativa de workflows e pipelines com interface visual. Apache 2.0. | 🟢 ATIVA | Apache 2.0 |
| 187 | Apache Airflow | Orquestração clássica de DAGs para pipelines de dados. Industry standard. Migre para v3. | 🟢 ATIVA | Apache 2.0 |
| 188 | Dagster | Pipeline de dados com assets tipados e definição declarativa de dependências. | 🟢 ATIVA | Apache 2.0 |
| 189 | Prefect | Orquestração Python moderna para pipelines. ControlFlow para workflows com IA. | 🟢 ATIVA | Apache 2.0 |
| 190 | Dagger | Definição de pipelines CI/CD e ambientes de dev como código portável. | 🟢 ATIVA | Apache 2.0 |
| 191 | Flowise | Builder visual para fluxos LangChain e agentes LLM. Arquivado Ago 2026. Code freeze Jul 29, EOL Ago 31. | ⬜ DEAD | Apache 2.0 |
| 192 | Langflow | Interface visual para construir agentes, workflows e APIs com LangChain/LangGraph. | 🟢 ATIVA | MIT |
| 193 | Dify | Plataforma para criar agentes, workflows, RAG e bots com interface visual e deploy em produção. | 🟢 ATIVA | Apache 2.0 |
| 194 | Typebot | Builder de chatbots e formulários conversacionais com interface visual. Fair Source license. | 🟡 ATENÇÃO | Fair Source |
| 195 | Botpress CE | Plataforma de bots conversacionais. Community Edition com funcionalidades limitadas comparado à versão comercial. | 🟡 ATENÇÃO | MIT |

---

## 11. UI/UX, Design, Frontend e App Builders

> ⚠️ Mistura design tools, app builders, CMS, BaaS, e-commerce e UI primitives. Sub-categorias recomendadas.

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 196 | Penpot | Design e prototipação colaborativa open source. Alternativa ao Figma com focus em design-dev bridge. | 🟢 ATIVA | MPL 2.0 |
| 197 | Appsmith | Builder para criar dashboards, painéis admin e apps internos conectados a APIs e bancos. | 🟢 ATIVA | Apache 2.0 |
| 198 | ToolJet | Builder open source para dashboards e admin panels com features AI. | 🟢 ATIVA | AGPL-3.0 |
| 199 | Budibase | Low-code para criar apps internos com AI agents e self-hosting. | 🟢 ATIVA | GPL v3/MPL |
| 200 | NocoDB | Transforma banco SQL em interface tipo planilha/airtable com colaboração. | 🟢 ATIVA | MIT |
| 201 | Baserow | Alternativa self-hosted ao Airtable. Planilha-database híbrida com UI. | 🟢 ATIVA | AGPL |
| 202 | Directus | API e painel admin sobre banco SQL existente. Headless CMS com AI assistant. | 🟡 ATENÇÃO | MSCL |
| 203 | Strapi | CMS headless Node.js com ecossistema de plugins para criar APIs personalizadas. | 🟡 ATENÇÃO | Source-available |
| 204 | Payload CMS | CMS headless TypeScript/Next.js com formulários customizáveis e autenticação embutida. | 🟢 ATIVA | MIT |
| 205 | TinaCMS | CMS baseado em Git/Markdown para projetos que usam Git como source of truth. | 🟡 ATENÇÃO | MIT |
| 206 | Supabase | Plataforma com Postgres, autenticação, storage e edge functions. Firebase alternativo. | 🟢 ATIVA | MIT/Apache 2.0 |
| 207 | PocketBase | Backend Go em arquivo único com auth, banco e real-time. Simples e leve. Pre-v1.0. | 🟡 ATENÇÃO | MIT |
| 208 | Hasura | Gera API GraphQL automaticamente sobre bancos PostgreSQL. | 🟢 ATIVA | Apache 2.0 |
| 209 | PostGraphile | Gera API GraphQL a partir de schema PostgreSQL. Menos ativo que Hasura. | 🟡 ATENÇÃO | MIT |
| 210 | Medusa | Backend commerce modular open source. Extensível para criar e-commerce. | 🟢 ATIVA | MIT |
| 211 | Vendure | E-commerce headless em TypeScript. Menor comunidade que Medusa. | 🟡 ATENÇÃO | MIT |
| 212 | Saleor | Plataforma commerce GraphQL. Menor comunidade que Medusa. | 🟡 ATENÇÃO | MIT |
| 213 | GrapesJS | Editor visual web para criar layouts HTML/responsive. | 🟡 ATENÇÃO | MIT |
| 214 | shadcn/ui | Componentes React copiáveis para criar design systems consistentes. | 🟢 ATIVA | MIT |
| 215 | Radix UI | Componentes primitives acessíveis e unstyled para montar interfaces React. | 🟢 ATIVA | MIT |

---

## 12. Analytics, Observabilidade, Produto e Replay

> ⚠️ Sub-categorias distintas: web analytics ≠ infra observability ≠ BI.

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 216 | PostHog | Analytics, session replay, feature flags e experiments para produto. Tudo-em-um. | 🟢 ATIVA | MIT |
| 217 | Matomo | Alternativa open source ao Google Analytics. Privacy-first, cookie-free. | 🟢 ATIVA | GPL v3 |
| 218 | Plausible | Analytics web simples e leve, sem cookies. Privacy-first. | 🟢 ATIVA | AGPLv3 |
| 219 | Umami | Analytics web leve e self-hosted. Simples e sem rastreamento. | 🟢 ATIVA | MIT |
| 220 | Metabase | Dashboards e queries sobre banco de dados sem precisar de SQL. BI acessível. | 🟢 ATIVA | AGPL |
| 221 | Apache Superset | BI corporativo para dashboards e visualização de dados. Apache Foundation. | 🟢 ATIVA | Apache 2.0 |
| 222 | Grafana | Dashboards para métricas, logs e traces. Observabilidade completa. | 🟢 ATIVA | AGPL |
| 223 | Prometheus | Coleta e query de métricas de sistemas. CNCF. Standard para monitoring. | 🟢 ATIVA | Apache 2.0 |
| 224 | Loki | Agregação e query de logs no ecossistema Grafana. | 🟢 ATIVA | Apache 2.0 |
| 225 | Tempo | Tracing distribuído para observabilidade de microsserviços. | 🟢 ATIVA | Apache 2.0 |
| 226 | OpenTelemetry Collector | Coleta, processa e exporta métricas, logs e traces. Padrão CNCF. | 🟢 ATIVA | Apache 2.0 |
| 227 | SigNoz | Observabilidade baseada em OpenTelemetry com backend ClickHouse. Alternativa ao Datadog. | 🟢 ATIVA | Apache 2.0 |
| 228 | OpenObserve | Logs, métricas, traces e analytics em um. Observabilidade completa. | 🟢 ATIVA | Apache 2.0 |
| 229 | Sentry | Rastreamento de erros e performance em aplicações. Detecta crashes e regressões. | 🟢 ATIVA | Apache 2.0 |
| 230 | Highlight.io | Session replay e error tracking para debug de UX e bugs em produção. | 🟡 ATENÇÃO | ? |
| 231 | OpenReplay | Session replay self-hosted para diagnosticar problemas de UX. | 🟡 ATENÇÃO | ? |

---

## 13. Produtividade, Colaboração, CRM, Suporte e Publicação

> ⚠️ Mistura scheduling, messaging, CRM, notes, file storage e social media. Sub-categorias recomendadas.

| # | Ferramenta | Resumo | Status | Licença |
|---|-----------|--------|--------|---------|
| 232 | Cal.com | Agendamento de reuniões com links personalizáveis. Self-hostable via Cal.diy. | 🟢 ATIVA | MIT |
| 233 | Documenso | Plataforma de assinatura eletrônica para documentos. Self-hosted. | 🟡 ATENÇÃO | ? |
| 234 | Plane | Gestão de projetos e tarefas com sprints e Kanban. Alternativa a Jira/Linear. | 🟡 ATENÇÃO | ? |
| 235 | Mattermost | Chat corporativo self-hosted, alternativa ao Slack com canais e threads. | 🟢 ATIVA | MIT |
| 236 | Zulip | Chat organizado por tópicos/streams para equipes. Mensagens organizadas por assunto. | 🟢 ATIVA | Apache 2.0 |
| 237 | Rocket.Chat | Chat self-hosted com integrações e video chat. Alternativa ao Slack/Teams. | 🟢 ATIVA | MIT |
| 238 | Chatwoot | Atendimento ao cliente com inbox omnichannel, WhatsApp, e CRM leve. | 🟢 ATIVA | MIT |
| 239 | Twenty | CRM moderno open source para equipes técnicas. Alternativa ao Salesforce. | 🟡 ATENÇÃO | MIT |
| 240 | Mautic | Automação de marketing com email campaigns e gestão de contatos. | 🟡 ATENÇÃO | Apache 2.0 |
| 241 | Postiz | Agendamento e publicação em redes sociais. Baixa visibilidade. | 🟡 ATENÇÃO | ? |
| 242 | Mixpost | Agendamento de posts em redes sociais self-hosted. Provavelmente sem manutenção. | ⬜ IRRELEVANTE | ? |
| 243 | AppFlowy | Workspace com docs, kanban e tasks. Alternativa open source ao Notion. | 🟡 ATENÇÃO | MIT |
| 244 | AFFiNE | Workspace local-first com docs, canvas branco e AI. Similar ao Notion. | 🟡 ATENÇÃO | Dual-license |
| 245 | Logseq | App de notas em grafo/outliner para segundo cérebro. Local-first, Markdown. | 🟢 ATIVA | MIT |
| 246 | Joplin | App de notas markdown com sincronização. Alternativa ao Evernote. | 🟢 ATIVA | MIT |
| 247 | Memos | Micro-notes para captura rápida de ideias. Estilo microblog pessoal. Markdown. | 🟡 ATENÇÃO | MIT |
| 248 | Outline | Wiki/documentação colaborativa para equipes com editor rico. | 🟡 ATENÇÃO | MIT |
| 249 | BookStack | Wiki estruturada com livros, capítulos e páginas. Simples e estável. | 🟢 ATIVA | MIT |
| 250 | Wiki.js | Wiki moderna com múltiplos backends (Markdown, Git, banco). Node.js. | 🟡 ATENÇÃO | MIT |
| 251 | Immich | Backup e gestão de fotos/vídeos self-hosted. Alternativa ao Google Photos. | 🟢 ATIVA | MIT |
| 252 | Nextcloud | Suite de produtividade: arquivos, calendário, contatos, tasks. OwnCloud fork. | 🟢 ATIVA | AGPLv3 |

---

## 14. Infra, Deploy, Self-Hosting e DevOps

> Boa coesão. Sub-grupos claros: PaaS, container mgmt, proxy, storage, secrets, IAM.

| #   | Ferramenta          | Resumo                                                                                           | Status     | Licença    |
| --- | ------------------- | ------------------------------------------------------------------------------------------------ | ---------- | ---------- |
| 253 | Coolify             | PaaS para deploy de apps, bancos e serviços em servidor próprio. Docker-based.                   | 🟢 ATIVA   | MIT        |
| 254 | Dokploy             | PaaS moderno para deploy self-hosted com Docker. Simples e direto.                               | 🟢 ATIVA   | MIT        |
| 255 | CapRover            | PaaS simples sobre Docker para deploy de apps. Menos ativo que Coolify/Dokploy.                  | 🟡 ATENÇÃO | MIT        |
| 256 | Dokku               | PaaS minimalista "Herói caseiro" via Git push e Docker. Muito maduro.                            | 🟢 ATIVA   | MIT        |
| 257 | Portainer CE        | Interface gráfica para gerenciar Docker, Swarm e Kubernetes.                                     | 🟢 ATIVA   | MIT        |
| 258 | Traefik             | Proxy reverso e load balancer com certificados SSL automáticos.                                  | 🟢 ATIVA   | MIT        |
| 259 | Caddy               | Servidor web com HTTPS automático e configuração simples em arquivo único.                       | 🟢 ATIVA   | MIT        |
| 260 | Nginx Proxy Manager | Interface gráfica para configurar proxy reverso e certificados SSL no Nginx.                     | 🟢 ATIVA   | MIT        |
| 261 | MinIO               | Object storage S3-compatible self-hosted. Compatível com ecossistema AWS S3.                     | 🟢 ATIVA   | AGPLv3     |
| 262 | Vaultwarden         | Servidor compatível com Bitwarden para gerenciamento de senhas. Mais leve que Bitwarden oficial. | 🟢 ATIVA   | MIT        |
| 263 | Keycloak            | SSO, OAuth2, OIDC e SAML para gestão de identidade e acesso. CNCF.                               | 🟢 ATIVA   | Apache 2.0 |
| 264 | Zitadel             | Plataforma de identidade e autenticação moderna. Ory-backed. MIT.                                | 🟢 ATIVA   | MIT        |

---

## 15. Segurança, Auditoria e Hardening

> Excelente coesão. Sub-grupos: vulnerability scanning, secrets detection, web security, network security, runtime security, policy.

| #   | Ferramenta        | Resumo                                                                                         | Status   | Licença    |
| --- | ----------------- | ---------------------------------------------------------------------------------------------- | -------- | ---------- |
| 265 | Trivy             | Scanner de vulnerabilidades em containers, IaC e dependências. CNCF. Industry standard.        | 🟢 ATIVA | Apache 2.0 |
| 266 | Grype             | Scanner de CVEs em imagens de containers e SBOMs.                                              | 🟢 ATIVA | Apache 2.0 |
| 267 | Syft              | Gera SBOM (lista de componentes) de imagens de containers e projetos.                          | 🟢 ATIVA | Apache 2.0 |
| 268 | Gitleaks          | Detecta segredos (API keys, tokens) commitados em repositórios Git.                            | 🟢 ATIVA | MIT        |
| 269 | TruffleHog        | Busca secrets em repositórios Git com validação de comprometimento.                            | 🟢 ATIVA | MIT        |
| 270 | OWASP ZAP         | Scanner de segurança para aplicações web (DAST). Encontra vulnerabilidades como SQL injection. | 🟢 ATIVA | Apache 2.0 |
| 271 | Nuclei            | Scanner de vulnerabilidades baseado em templates reutilizáveis. Rápido e configurável.         | 🟢 ATIVA | MIT        |
| 272 | Wazuh             | Monitoramento de segurança, logs e compliance (SIEM/XDR).                                      | 🟢 ATIVA | GPL v2     |
| 273 | Suricata          | Detecção e prevenção de intrusão na rede (IDS/IPS). Analisa tráfego de rede.                   | 🟢 ATIVA | GPL v2     |
| 274 | Falco             | Detecção de comportamentos suspeitos em containers e Kubernetes em tempo real.                 | 🟢 ATIVA | Apache 2.0 |
| 275 | Open Policy Agent | Política como código para controle de acesso e autorização em infra e aplicações.              | 🟢 ATIVA | Apache 2.0 |
| 276 | Kyverno           | Engine de políticas para Kubernetes. Valida e modifica resources do cluster automaticamente.   | 🟢 ATIVA | Apache 2.0 |

---

## ⬜ Ferramentas Removidas (Irrelevantes ou Substituídas)

| # | Ferramenta | Motivo da Remoção | Substituto Recomendado |
|---|-----------|-------------------|----------------------|
| 5 | AutoGen | Maintenance mode desde 2025. | Microsoft Agent Framework (MAF) 1.0 |
| 6 | Semantic Kernel | Maintenance mode desde 2025. | Microsoft Agent Framework (MAF) 1.0 |
| 18 | OpenAgents | Sem evidência de manutenção (versão original xlang-ai). | openagents-org (ativo) |
| 25 | Roo Code | Arquivado Mai 2026. | ZooCode (fork comunidade) ou Cline |
| 26 | Tabby | GitHub "Archived" badge. | Continue.dev, Cline |
| 28 | Devika | 1 star, experimental. | — |
| 68 | MCPJam Inspector | Menos proeminente que o oficial. | MCP Inspector oficial |
| 69 | AutoMCP | Sem evidência de manutenção. | — |
| 71 | MCP-SandboxScan | Acadêmico (arXiv). | mcp-scan |
| 74 | MCP Pitfall Lab | Provavelmente acadêmico. | — |
| 83 | EasyOCR | Maintenance inactive (Snyk flag). | Marker, Surya, PaddleOCR |
| 100 | Helicone | Adquirido por Mintlify. | Langfuse, Phoenix |
| 126 | YaCy | Pouca atividade, 3.3k stars. | SearxNG |
| 130 | AUTOMATIC1111 | Último release Feb 2025, sem Flux. | Stable Diffusion WebUI Forge ou ComfyUI |
| 133 | Fooocus | LTS desde 2023. | InvokeAI ou ComfyUI |
| 161 | Bark | Abandonado desde 2023. | Piper, Bark.cpp |
| 164 | Demucs | Repositório Meta arquivado Jan 2025. | demucs.rs (Rust) |
| 173 | TGI | Maintenance mode desde Dec 2025. | vLLM ou SGLang |
| 177 | GPT4All | Último release Feb 2025. | Ollama, Jan |
| 178 | OpenRouter | Comercial, não open source. | — |
| 191 | Flowise | Arquivado Ago 2026. | Langflow, Dify |
| 242 | Mixpost | Provavelmente sem manutenção. | Postiz |

---

## 📋 Matriz de Decisão Rápida

| Coluna | Opções |
|--------|--------|
| **Status** | 🟢 ATIVA / 🟡 ATENÇÃO / ⬜ REMOVIDA |
| **Licença** | OSI (MIT/Apache/GPL) / Fair-code / Source-available / Proprietary |
| **Self-host** | ✅ Sim / ⚠️ Parcial / ❌ Cloud-only |
| **MCP** | ✅ Sim / ⚠️ Parcial / ❌ Não |
| **dev-Brain fit** | ✅ Alta / ⚠️ Média / ❌ Baixa |
| **Prioridade** | P1 (essencial) / P2 (alto) / P3 (médio) / P4 (baixo) |

### Prioridades para dev-Brain:

**P1 — Essencial**: Ollama, llama.cpp, Qdrant, Chroma, pgvector, LangGraph, CrewAI, OpenHands, Aider, Continue, Cline, Docling, Marker, RAGFlow, LightRAG, GraphRAG, Langfuse, n8n, Playwright, FFmpeg, whisper.cpp, Trivy, Semgrep, Portainer, Coolify, Grafana, PostHog

**P2 — Alto**: Mastra, OpenAI Agents SDK, vLLM, SGLang, LocalAI, Haystack, AnythingLLM, Mem0, Letta, Crawl4AI, Firecrawl, browser-use, ComfyUI, InvokeAI, Langflow, Dify, Trigger.dev, Temporal, Kestra, Airflow, Supabase, Penpot, Mattermost, Zulip, Immich, Logseq

**P3 — Médio**: Agno, PydanticAI, CAMEL-AI, DSPy, MCP tools, WhisperX, Amphion, Piper, mcp-scan, Memos, AppFlowy, BookStack, Stable Diffusion WebUI Forge

**P4 — Baixo**: Ferramentas nicho, extensions, ou com sobreposição significativa com P1-P3

---

> **Última validação**: 2026-09-15
> **Remoções**: 22 ferramentas (irrelevantes ou substituídas por algo melhor)
> **Próxima revisão**: 2026-12-15
