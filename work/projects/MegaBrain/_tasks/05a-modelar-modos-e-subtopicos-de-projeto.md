---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[05-modos-proprios-noticias-vlogs-coletaneas|P2 — Criar modos de vídeo próprios, sem herdar regras de ficção]]"
id: mb-content-mode-contracts-20260929
title: Modelar modos e subtópicos de projeto
type: subtask
status: blocked
priority: medium
start: 2026-10-02
due: ""
progress: 70
assignees:
  - "[[pedro cezar]]"
tags:
  - formatos
  - produto
  - ux
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T05:25:01-03:00
---

# Modelar modos e subtópicos de projeto

Project: [[MegaBrain|MegaBrain]]
Parent: [[05-modos-proprios-noticias-vlogs-coletaneas|P2 — Criar modos de vídeo próprios, sem herdar regras de ficção]]

## Resultado esperado

Definir registry/contrato versionado para narrativa original, notícia, vlog e coletânea visual; conectar a projetos/subtópicos para separar linhas editoriais.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Cada modo lista campos obrigatórios/opcionais e fluxo próprio sem importar automaticamente `short_45s`.
- [ ] Projeto pode organizar modos/subtópicos sem criar hierarquia rígida ou duplicar briefing.
- [ ] Migração preserva histórias narrativas já existentes e seus gates.

## Entrega — 2026-10-02

- Arquitetura documentada em `docs/content-mode-contracts.md`, linkada pelo README. Separa `content_mode` (fluxo/gates) de `content_profile` (receita editorial versionada), define contratos para narrativa original, notícia factual, vlog e coletânea visual, e declara campos requeridos/opcionais/proibidos.
- Projeto fica como contêiner editorial; taxonomia/subtópico opcional para agrupar conteúdo sem fixar profundidade nem duplicar briefing. O modo é sempre seleção explícita, não inferência pela categoria.
- Plano aditivo fixa modo/profile e versões por ideia/roteiro, não reinterpreta registros existentes; narrativa legada continua `original_narrative` + profile/`short_45s` existente.
- Auditoria em código/schema: `content_profiles` já é versionado; `taxonomy_nodes` já tem `project_id`, `parent_id` e vínculo opcional `default_content_profile_id`. Entretanto, API ainda não expõe um registry de modos e `TaxonomyNodeCreate/Patch` não configura o profile padrão. `/historias` continua limitado ao formato narrativo `short_45s`.
- Importante: entrega desta subtask é **modelagem/documentação**, não implementação runtime. Notícias, vlogs, coletâneas e associação de modo/perfil continuam indisponíveis até as subtasks dependentes implementarem API/UI/gates.

## Review

1. **Campos próprios e sem herdar `short_45s` — atendido como contrato.** Matriz distingue required/optional/forbidden e gates; narrativa existente é modo explícito.
2. **Projeto organiza modos/subtópicos sem hierarquia rígida nem briefing duplicado — atendido como modelo alvo, parcialmente suportado pela estrutura existente.** Taxonomia atual é parent-based mas não impõe sequência de kinds; modo ainda não está associado pela API.
3. **Migração preserva narrativa legada — atendido como plano aditivo verificável.** Sem update destrutivo, rewrite de IDs ou troca automática de gates/profile.

Validação: `git diff --check`; links locais README→doc conferidos; leitura comparativa do README, `content_profiles`, migrations `projects/taxonomy_nodes` e rotas de taxonomia. Nenhuma chamada externa, geração ou mutação no banco real. API/UI runtime intencionalmente não alteradas nesta subtask de modelagem.


## Auditoria cruzada de status e código — 2026-10-02

- O contrato/modelo documental foi entregue em `docs/content-mode-contracts.md`; narrativa, notícia, vlog e coletânea estão especificados. Essa parte permanece válida.
- A tarefa, porém, não satisfaz todos os critérios de aceite marcados no frontmatter: o runtime ainda não expõe registry de modos, `/historias` restringe o formato a `short_45s`, e taxonomia/API não permite associar modo/perfil por subtópico. O próprio review anterior registra essas limitações.
- Evidência estática no worktree `agent/backlog-loop`: `workers/megabrain/story/group_routes.py` restringe perfil a `Literal["short_45s"]`; `groups.py` só publica esse formato; UI de `/historias` filtra perfis narrativos.
- Reaberta como `blocked`, não `done`: a documentação/spec é conclusão parcial; implementação de schema/API/gates e fluxo UI é necessária para cumprir o aceite. Dependência real está no trabalho de `05d`; não criar UI falsa antes da API.
