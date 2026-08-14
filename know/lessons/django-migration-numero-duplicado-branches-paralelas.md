---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, python-django, git]
keywords: [django migration, numero duplicado, 0013, conflito de migrations, deploy_preview, makemigrations --merge, branches paralelas]
aliases: [django-migration-numero-duplicado-branches-paralelas]
---
# Duas migrations com o mesmo número em branches paralelas quebram o deploy

**Contexto:** duas branches diferentes do mesmo app Django (`message_queue`) criaram migration com o mesmo número sequencial (`0013_...`) a partir do mesmo ponto da árvore — uma foi mergeada em staging antes da outra.

**Sintoma:** `Pipeline falhou no deploy_preview: conflito de migrations Django no message_queue (duas 0013)`. Localmente, `makemigrations --check --dry-run` levanta `NodeNotFoundError` ou aponta múltiplos leaf nodes no grafo do app.

**Causa:** cada branch gerou sua migration a partir da mesma migration-base (`0012_...`), sem saber da outra. Django não rejeita dois arquivos com o mesmo prefixo numérico por si só — o problema real é o grafo de dependências ter dois nós irmãos sem migration de merge entre eles.

**Solução:**
1. `ls apps/<app>/migrations/ | sort` — confirmar visualmente os dois arquivos com número igual.
2. Renomear a migration da SUA branch pra continuar a sequência depois da que já está em staging/main (`git mv 0013_sua.py 0014_sua.py`).
3. Atualizar o `dependencies` dentro do arquivo renomeado pra apontar pra migration real que já é `0013` (a que ficou com o número).
4. Se havia uma migration seguinte na sua branch dependendo da sua `0013` antiga, renomear e atualizar a dependency dela também (efeito cascata).
5. Confirmar com `python manage.py makemigrations --check --dry-run <app>` — deve responder "No changes detected", sem erro de grafo.

Alternativa mais rápida quando não há cascata a corrigir: `python manage.py makemigrations --merge` gera uma migration de merge em vez de renumerar — mas isso deixa um arquivo extra só de merge; renumerar é mais limpo quando só 1-2 arquivos estão envolvidos.

**Evitar futuro:** antes de abrir PR/MR, `git fetch origin main && git diff origin/main...HEAD --name-only -- '*/migrations/*'` e comparar contra o que já existe em `main`/staging — se o número mais alto local já existe lá com conteúdo diferente, renumerar antes do review, não depois.

**Visto em:** [[daily/2026-08-07]]
