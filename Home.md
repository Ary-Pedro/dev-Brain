---
type: moc
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: human
source: human
status: active
last_verified: 2026-09-01
token_policy: summary-first
tags: [meta, home, dashboard]
aliases: [Início, Home]
banner: "[[assets/banners/home.svg]]"
banner-y: 48
cssclasses: [dashboard, wide-page]
---
x'# dev-Brain

> Entrada operacional. O mapa técnico completo continua em [[00-index]].

> [!home-card] Projetos
> [[projects-board|Dashboard]] · [[projects.base|Base nativa]] · `projects/`

> [!home-card] Execução
> comando `Project Manager: Open dashboard` · [[tasks-board|Checklists]] · [[tasks-open|Tarefas abertas]] · [[ai-triggers|Fila IA]]

> [!home-card] Conhecimento
> [[lessons-board|Lições]] · [[tags-board|Tags]] · [[routing|Roteamento]]

> [!home-card] Captura
> **Daily de hoje:** comando `Daily notes: Open today’s daily note` · `templates/` · [[flow|Fluxo operacional]]

## Projetos ativos

```dataview
TABLE WITHOUT ID file.link AS "Projeto", status AS "Status", token_weight AS "Peso", stack AS "Stack"
FROM "projects"
WHERE type = "project" AND status != "deprecated"
SORT choice(token_weight = "crítico", 0, choice(token_weight = "alto", 1, choice(token_weight = "médio", 2, 3))) ASC
```

Sem Dataview: [[projects-board|abrir tabela estática de projetos]].

## Próximas tarefas

```tasks
not done
tag includes #task
sort by priority
sort by due
limit 12
```

Sem Tasks: [[tasks-board|abrir Kanban]].

## Atalhos de manutenção

- Regenerar dashboards: `python3 dashboards/build-dashboards.py`
- Saúde do vault: `python3 scripts/doctor.py`
- Restaurar plugins: `bash scripts/install-plugins.sh`
- Projetos operacionais: comando `Project Manager: Open dashboard`
