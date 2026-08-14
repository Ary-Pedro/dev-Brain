---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, python-django]
keywords: [update_fields, save, stale object, partial save, django orm]
aliases: [django-update-fields-nao-sobrescreve-outras-colunas]
---
# `save(update_fields=[...])` não sobrescreve colunas fora da lista, mesmo com objeto stale

**Contexto:** review de código apontando "objeto em memória com campo X desatualizado, e um `save(update_fields=[...])` que não inclui X vai sobrescrever X no banco com o valor stale".

**Sintoma:** alegação tipo: "`cc.status` mudou em outra transação/instância, e depois `cc.save(update_fields=["session", "updated_at"])` vai reverter `status` pro valor antigo".

**Causa:** confusão sobre o que `update_fields` faz. Django monta o `UPDATE` SQL usando **apenas** as colunas listadas em `update_fields` — `UPDATE tabela SET session=%s, updated_at=%s WHERE id=%s`. Nenhuma outra coluna aparece na cláusula `SET`, então nenhuma outra coluna é tocada, **independente do que o objeto Python tem em memória** para os campos omitidos.

**Solução:** ao revisar esse padrão, confirme o `update_fields` explícito no `.save()`. Se a coluna preocupante não está na lista, não há risco de sobrescrita — é comportamento garantido do Django, não uma coincidência.

**Evitar futuro:** ao levantar esse tipo de achado em review, cite o SQL gerado (ou teste com `django.test.utils.CaptureQueriesContext`) antes de reportar como bug. "Objeto stale + `update_fields` parcial" só é perigoso se a coluna problemática **está** na lista.

**Visto em:** [[daily/2026-08-07]] · stack [[python-django]]
