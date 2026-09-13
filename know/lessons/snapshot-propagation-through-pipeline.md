---
tags: [lesson, python, architecture]
keywords: [snapshot, validation, canon, pipeline]
---
# Snapshot precisa atravessar toda a cadeia

**Contexto:** produção versionada reutiliza atores/cenários em contextos isolados.
**Sintoma:** JSON congela identidade, mas sanitizador, validador ou renderer consulta catálogo global e altera/reprova elenco legítimo.
**Causa:** snapshot persistido sem propagação nos consumidores intermediários.
**Solução:** passar contexto explicitamente por sanitização, reparo, validação, persistência e render; em contexto explícito, vazio também é escolha válida, não sinal para fallback global. Testar consumidores com catálogo global indisponível e snapshots de outro universo.
**Evitar futuro:** rastrear reads globais durante implementação, não só gravação do snapshot. CAS e avanço de episódio/cânone precisam mesma transação.
**Visto em:** [[daily/2026-09-13]] — MegaBrain M08/M09.
