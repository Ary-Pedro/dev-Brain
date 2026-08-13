---
name: api-design
description: Desenho de API/contrato — recursos REST, verbos/status corretos, formato de erro consistente, idempotência, paginação, versionamento, validação na borda (Zod/serializer/DTO). Use ao criar/revisar endpoint, contrato HTTP ou integração. Leia ~/devSpace/dev-Brain/know/{error-handling,security,naming}.md antes. Contrato é promessa: quebrar silenciosamente = bug do consumidor.
---

# /api-design — contrato que não mente

Antes: `~/devSpace/dev-Brain/know/error-handling.md` + `security.md` + `naming.md`.

## REST essencial
- **Recurso, não verbo na URL:** `/orders/{id}` + método HTTP. Coleção plural. Sem `/getOrderById`.
- **Verbo↔intenção:** GET (lê, seguro, idempotente) · POST (cria) · PUT (substitui, idempotente) · PATCH (parcial) · DELETE (idempotente).
- **Status corretos:** 200/201/204 · 400 (input inválido) · 401 (não autenticado) · 403 (sem permissão) · 404 · 409 (conflito) · 422 (semântica) · 429 (rate) · 5xx (erro nosso). Nunca 200 com `{"error":...}`.
- **Erro consistente:** corpo padrão `{code, message, details?}` em toda rota. Mensagem acionável, sem stack/segredo vazado ([[security]]).

## Robustez
- **Validação na borda:** Zod (controller TS), serializer (DRF), DTO+Bean Validation (Spring). Nunca confie no cliente.
- **Idempotência:** operação sensível (cobrança) com chave de idempotência → reenvio não duplica (ver [[database]]).
- **Paginação:** sempre em coleção (keyset > offset em volume). Limite default + máx.
- **Versionamento:** `/v1/` ou header; mudança breaking = nova versão, não quebra a atual.
- **Contrato explícito:** tipos de entrada/saída documentados (OpenAPI/TSDoc). Campo novo = opcional; remover = breaking.

## Saída
Endpoint(s): rota · método · status · forma de erro · validação · idempotência/paginação se cabe. Aponta o que é breaking. Imita o padrão de API já no repo.
