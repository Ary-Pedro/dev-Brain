---
tags: [lesson, scheduling, workflows]
keywords: [human-first, fila, fifo, admission-control, ram, prioridade, automacao, preempcao]
aliases: [prioridade-humana-admissao-por-recursos]
---

# Prioridade humana deve agir na admissão por recursos

**Contexto:** Fábricas assíncronas misturam trabalhos interativos iniciados por pessoas e lotes automáticos, todos competindo por CPU, GPU ou RAM limitada.

**Sintoma:** Interpretar “humano primeiro” como aprovação manual de cada etapa ou interrupção de trabalhos ativos serializa a fábrica, desperdiça capacidade e mistura prioridade operacional com julgamento editorial.

**Causa:** Autorização/aprovação, prioridade da fila e disponibilidade de recurso foram modeladas como um único estado.

**Solução:** Separar os três eixos. Cada job declara classe e peso estimado; um admission controller só inicia trabalho que cabe no orçamento. Ao liberar capacidade, o humano mais antigo vence automáticos ainda não iniciados; automáticos preservam FIFO entre si. Jobs ativos terminam normalmente. Autorização automática e aprovação editorial permanecem estados distintos.

**Evitar futuro:** Especificar sempre se prioridade vale na entrada, na execução ou por preempção. Preferir prioridade de admissão + leases/heartbeats; só implementar preempção real quando a atividade for comprovadamente interrompível e retomável.

**Visto em:** [[daily/2026-09-07]] · stack [[devops]]
