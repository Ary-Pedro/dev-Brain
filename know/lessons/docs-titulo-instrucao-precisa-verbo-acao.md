---
tags: [lesson, docs, claude-md, agents-md]
keywords: [mandatory, obrigatório, título de seção, instrução para IA, CLAUDE.md, AGENTS.md, graphify]
aliases: [docs-titulo-instrucao-precisa-verbo-acao]
---

# Título de seção "(Mandatory)"/"(Obrigatório)" sem verbo de ação não muda comportamento

**Contexto:** Seções de instrução em `CLAUDE.md`/`AGENTS.md` (ex.: uso obrigatório do
Graphify antes de explorar código) marcadas só com a tag `(Mandatory)` no título.

**Sintoma:** Usuário pede "comentário mais claro" — a tag sozinha lê como categoria
("isso aqui é obrigatório"), não como instrução de quando agir.

**Causa:** Tag isolada não carrega verbo de ação nem gatilho de uso. O agente vê a
palavra "Mandatory" mas o título não diz *quando* aplicar a regra.

**Solução:** Título passa a incluir o gatilho de uso explícito, não só a tag:

- Antes: `### 1.17 Graphify Knowledge Graph (Mandatory)`
- Depois: `### 1.17 Graphify Knowledge Graph (Mandatory — use whenever exploring code; follow instructions below)`
- pt-BR: `(Obrigatório — use sempre que for consultar o código; siga as instruções abaixo)`

**Evitar futuro:** Ao escrever/revisar seção de instrução obrigatória em `CLAUDE.md`/
`AGENTS.md`, título carrega tag + verbo de ação (quando/o quê fazer), não só a tag.

**Visto em:** [[daily/2026-08-20]] · sessão nivelamento `devops/719-publish-graphify-knowledge-graph` com staging, ticket #719, projeto mailerweb.panel.v2.
