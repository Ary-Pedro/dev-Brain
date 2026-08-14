---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, python-django, concurrency]
keywords: [transaction.atomic, with block, exception propagation, rollback, mutação pós-transação]
aliases: [django-atomic-block-mutacao-pos-with-inalcancavel-em-excecao]
---
# Código depois de `with transaction.atomic():` nunca roda se o bloco levantou exceção

**Contexto:** review de código com um padrão `with transaction.atomic(): ... <código> ...` seguido de mutação de objeto Python **fora** do `with`, feita pra refletir o resultado pro chamador.

**Sintoma:** alegação tipo: "se o código dentro do `atomic()` falhar, a transação reverte no banco, mas o objeto Python já foi mutado depois — estado inconsistente entre memória e banco".

**Causa:** mal-entendido sobre o fluxo de controle do `with`. Se uma exceção é levantada **dentro** do bloco, o `__exit__` do `transaction.atomic()` faz o rollback e **repropaga** a exceção (não a engole). Python nunca chega ao código escrito **depois** do `with` — ele só executa se o bloco terminou sem erro. Mutação e rollback são **mutuamente exclusivos** nesse padrão, nunca simultâneos.

**Solução:** ao revisar, identifique se o código suspeito está dentro ou fora do `with`. Se está depois (mesma indentação do `with`, não dentro dele), só é alcançado no caminho de sucesso — não há inconsistência possível por essa via. Se a preocupação é genuína, o caso precisa ser: código que muta o objeto **dentro** do próprio `with`, antes de uma exceção potencial mais adiante no mesmo bloco.

**Evitar futuro:** ao levantar esse achado, aponte a indentação exata da mutação relativa ao `with`. "Mutação depois do bloco atômico" quase nunca é bug — é o retorno do valor final pro chamador, só alcançável no caminho feliz.

**Visto em:** [[daily/2026-08-07]] · stack [[python-django]]
