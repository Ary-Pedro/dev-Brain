---
type: note
scope: megabrain
brain_policy: dev-brain
write_policy: dev-brain-only
audience: ai
source: graphify
status: active
confidence: high
last_verified: 2026-07-30
token_policy: summary-first
tags: [graph, code, megabrain]
aliases: [megabrain-graph]
---

# megabrain — grafo de código

> Estrutura real do código (graphify, AST). **1929 nós · 4353 arestas · 146 módulos**.
> Mapa do projeto: [[megabrain]] · relatório bruto: `graph/megabrain/GRAPH_REPORT.md` · grafo: `graph/megabrain/graph.json`.

## Módulos (comunidades, nomeadas pela pasta dominante)

| Módulo | Nós | Pastas | Exemplos |
|--------|-----|--------|----------|
| **workers** | 106 | workers (105), (raiz) (1) | `ContentProfileTests`, `profiles.py`, `Any`, `ValueError` |
| **workers** | 105 | workers (105) | `api.py`, `Any`, `_jsonable()`, `_script()` |
| **workers** | 78 | workers (78) | `script_gen.py`, `_call_llm()`, `write_episode()`, `run()` |
| **workers** | 60 | workers (49), workflows (10), (raiz) (1) | `LLMIndisponivel`, `CharacterValidationError`, `CreateCharacterWorkflow`, `CharacterAlreadyExistsError` |
| **workers** | 59 | workers (59) | `cli.py`, `set_concept_status()`, `_category_requires_image()`, `publicar()` |
| **apps/studio** | 49 | apps/studio (49) | `page.tsx`, `ActorTab()`, `exactError()`, `voices.ts` |
| **tools** | 47 | tools (47) | `build_studio.py`, `Appsmith`, `main()`, `review_page_widgets()` |
| **apps/studio** | 44 | apps/studio (44) | `SceneReviewBoard.tsx`, `api.ts`, `api()`, `pt()` |
| **workers** | 34 | workers (34) | `VideoGenTests`, `animate_scene()`, `videogen.py`, `VideoGenerationError` |
| **workers** | 34 | workers (34) | `characters.py`, `Path`, `migrate_legacy_layout()`, `capture_cast_versions()` |
| **workers** | 33 | workers (33) | `Path`, `script_scenes()`, `_script_workdir()`, `upload_music()` |
| **apps/studio** | 32 | apps/studio (32) | `page.tsx`, `CriarFlow()`, `noticeClass()`, `exactError()` |
| **apps/studio** | 32 | apps/studio (32) | `dependencies`, `devDependencies`, `package.json`, `scripts` |
| **apps/studio** | 28 | apps/studio (28) | `cn()`, `index.ts`, `cn.ts`, `Input.tsx` |
| **workers** | 27 | workers (27) | `run()`, `quality_gate.py`, `_unfinished()`, `_visual_direction_ok()` |

## Hubs (god nodes — maior conectividade)

| Símbolo | Grau | Arquivo |
|---------|------|---------|
| `api.py` | 160 | `workers/megabrain/api.py` |
| `Any` | 112 | `workers/megabrain/api.py` |
| `page.tsx` | 59 | `apps/studio/app/personagens/page.tsx` |
| `LLMIndisponivel` | 57 | `workers/megabrain/story/script_gen.py` |
| `CharacterValidationError` | 56 | `workers/megabrain/story/characters.py` |
| `_run_locked()` | 54 | `workers/megabrain/media/render.py` |
| `CreateCharacterWorkflow` | 53 | `workflows/temporal/create_character.py` |
| `characters.py` | 53 | `workers/megabrain/story/characters.py` |
| `render.py` | 53 | `workers/megabrain/media/render.py` |
| `CharacterAlreadyExistsError` | 52 | `workers/megabrain/story/characters.py` |
| `CreateContentWorkflow` | 51 | `workflows/temporal/create_content.py` |
| `CharacterInput` | 50 | `workflows/temporal/create_character.py` |

> Hub com grau muito alto + nome genérico = candidato a quebrar em peças menores (ver [[_strategy]]).

Ver [[00-graph-index]] · padrões em [[routing]].