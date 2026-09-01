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
tags: [meta, tags, dashboard]
cssclasses: [dashboard]
---

# 🏷️ Tags — mapa e convenção

> Gestão segura com **Tag Wrangler**. Migração em massa não foi feita: histórico e wikilinks permanecem intactos.

## Tags mais usadas

```dataview
TABLE WITHOUT ID key AS "Tag", length(rows) AS "Notas"
FLATTEN file.tags AS tag
GROUP BY tag
SORT length(rows) DESC
LIMIT 40
```

## Convenção incremental

| Família | Uso | Exemplo |
|---|---|---|
| `#task` | ação operacional consultável pelo Tasks | `- [ ] Revisar API #task` |
| `#projeto/<slug>` | tarefa/nota ligada a projeto | `#projeto/prontuario` |
| `#area/<nome>` | área transversal durável | `#area/infra` |
| `#status/<valor>` | usar só quando frontmatter `status` não bastar | `#status/bloqueado` |
| tags simples | assunto/conhecimento existente | `#django`, `#testing` |

## Regras

1. Frontmatter continua fonte principal para `type`, `status`, `scope` e políticas.
2. Tags servem descoberta transversal; não duplicar toda propriedade como tag.
3. Renomear tag existente pelo **Tag Wrangler**, nunca busca/substituição cega.
4. Novas tarefas sempre recebem `#task`; checklists de referência não.

Abrir painel nativo: comando **Tags: Show tags**. Ver [[_frontmatter]] · [[tasks-open]].
