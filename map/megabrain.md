---
type: note
scope: megabrain
repo_path: ~/devSpace/projeto/megabrain
brain_policy: dev-brain
write_policy: dev-brain-only
audience: ai
source: human
status: active
confidence: medium
last_verified: 2026-07-30
token_policy: summary-first
tags: [map, projeto, typescript-next, python]
---

# megabrain — mapa do projeto

> Monorepo de geração de conteúdo/vídeo. Projeto **independente** (sem domínio MailerWeb).
> Localização: `~/devSpace/projeto/megabrain` · repo git `origin=github.com/Ary-Pedro/megabrain` (branch `main`).
> **Não tem `CLAUDE.md` próprio** — aplicar governança `know/` + este mapa.

## Stack

- **TS/Next (grosso do código, ~4587 arqs):** `apps/studio` (front) + `workers/timeline-remotion` (render de vídeo Remotion).
- **Python (~89 arqs):** `workers/` (content, megabrain) — pipeline de conteúdo; `requirements.txt` em `workers/`.
- **Infra:** Docker (`workers/Dockerfile`), orquestração de workflows.
- **Tooling:** `tools/appsmith`.

## Estrutura (por peso no grafo AST)

| Dir | Nós no grafo | Papel |
|-----|-----|-------|
| `workers/` | 1527 | Workers de processamento (Python + `timeline-remotion` TS) — núcleo. |
| `apps/studio` | 319 | App front (studio). |
| `tools/` | 47 | Ferramental (`appsmith`). |
| `workflows/` | 29 | Definição de workflows. |
| `db/` | 2 | Camada de dados. |

- `data/` (assets de mídia: json/jpg/wav/mp4) fica **fora do grafo** — excluído via `extra_excludes=['data/']` no `build-all.sh` (ver [[graphify-readonly-repo-scratch-pattern]]).

## Roteamento

Projeto **independente** → consultar **somente dev-Brain**. Não citar apps/fluxos/regras do MailerWeb (anti-alucinação). Regra completa em [[routing]].

## Padrões aplicáveis

Governança universal (`know/`): [[_principles]] · [[code-style]] · [[naming]] · [[error-handling]] · [[security]] · [[performance]] · [[testing]].
Por stack: [[typescript-next]] (apps/studio, timeline-remotion) · Python nos `workers/`.

## Estrutura de código (grafo)

Grafo AST: [[megabrain-grafo]] · relatório bruto `graph/megabrain/GRAPH_REPORT.md`.

> ⚠️ `graphify-out/` foi criado **dentro** do repo pelo `build-all.sh` (repo gravável, não read-only) — não é gitignored lá ainda. Ver pendência em [[00-graph-index]].

---
Voltar ao [[00-index]].
