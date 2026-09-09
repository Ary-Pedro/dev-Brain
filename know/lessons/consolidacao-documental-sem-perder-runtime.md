---
tags: [lesson, documentation, migration]
keywords: [markdown, runtime, working-tree, backup, checksum]
aliases: [consolidacao-documental-sem-perder-runtime]
---

# Consolidar documentação sem perder runtime

**Contexto:** repositório deve manter poucos documentos canônicos, mas produz arquivos Markdown como artefatos.
**Sintoma:** planos/logs duplicados misturam estado histórico e atual; deleção global por extensão atingiria roteiros/manifestos.
**Causa:** documentação autoral, conhecimento operacional e saída de execução foram tratados como um conjunto.
**Solução:** inventariar arquivos Git; ler decisões; arquivar working tree fora do repo com SHA-256 e patch local; consolidar operação/plano; remover somente arquivos conferidos; gate sobre rastreados e novos não ignorados.
**Evitar futuro:** excluir dependências/runtime do gate, não da preservação. Distinguir implementado, validado por mocks e aprovado LIVE.
**Visto em:** [[daily/2026-09-09]]
