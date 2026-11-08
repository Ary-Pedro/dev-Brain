---
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
confidence: high
last_verified: 2026-11-08
token_policy: full
tags: [lesson, encoding, testing, frontend]
keywords: [UTF-8, PowerShell, mojibake, cache, servidor, hash]
---

# Confirme os bytes e o artefato servido antes de corrigir encoding

**Problema:** uma saída PowerShell parece corrompida, enquanto o navegador exibe português correto; uma mudança local pode também não aparecer na interface aberta.

**Causa:** decodificação padrão do terminal e servidores antigos ou instalados em outra pasta podem produzir evidências diferentes do arquivo fonte atual.

**Solução:** ler o arquivo com UTF-8 explícito, inspecionar pontos de código quando necessário e comparar hashes do arquivo local e da resposta HTTP. Confirmar o processo dono da porta e o diretório de assets. Depois validar o DOM e o estilo computado.

**Prevenção:** não remover acentos nem substituir caracteres globalmente com base apenas no console. Usar versão nos assets alterados e um servidor identificado para a revisão. Testar `display` computado: a propriedade `hidden` pode ser sobreposta pelo CSS.
