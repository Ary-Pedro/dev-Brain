---
token_policy: summary-first
type: moc
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: human
source: ai
status: active
tags: [meta, dashboard]
---
# ⏳ Correções abertas — dashboard

> [!important] Este board **não** guarda tarefa
> Tarefa mora só no Kanban: [[tasks-board]]. Aqui é consulta automática sobre `know/corrections`.
>
> Antes existiam duas listas de pendência e elas divergiram — `tasks-board` pedia "geradores emitirem frontmatter canônico" enquanto este board marcava a mesma coisa como feita. Uma fonte só, por isso.

## Correções registradas

```dataview
TABLE status, scope, last_verified
FROM "know/corrections"
WHERE contains(tags, "corrections")
SORT status ASC
```

## Lições recentes

```dataview
TABLE scope, last_verified
FROM "know/lessons"
SORT last_verified DESC
LIMIT 10
```

## Saúde do vault

Não dá pra consultar por Dataview — roda no terminal:

```bash
cd ~/devSpace/dev-Brain && python3 scripts/doctor.py
```

Frontmatter fora do schema, wikilink quebrado, `repo_path` inexistente e card sem digest saem aí. Ver também [[graph-health-board]].

---

Histórico de sessão fica em `daily/`, não aqui. Ver [[00-index]].
