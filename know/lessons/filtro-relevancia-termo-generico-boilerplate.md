---
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
confidence: high
last_verified: 2026-12-14
token_policy: full
tags: [lesson, search, relevance]
keywords: [search, relevância, filtro de área, boilerplate, termo genérico, substring, vaga]
---

# Termos genéricos de descrição contaminam filtros de relevância

**Contexto:** Adapter Lever filtrava postagens usando OR de qualquer termo do grupo de área contra título e descrição completos.
**Sintoma:** Busca pela família IA também retornou `Developer .NET Master` e `Consultor Tax Oracle`.
**Causa:** Descrições repetiam o texto institucional da empresa sobre “AI”; busca por substring aceita menções genéricas e partes de palavras.
**Solução:** Comparar termos com limites de palavra; procurar no título primeiro; na descrição, ignorar termos genéricos isolados (`AI`, `IA`, `inteligência artificial`) e aceitar sinais mais específicos do grupo.
**Evitar futuro:** Derivar regressões de resultados reais fora de área antes de ampliar o dicionário. Self-check deve cobrir título positivo, termo específico no corpo, boilerplate rejeitado e ausência de grupo literal sem filtro inferido.

**Evidência:** Run público `5496d99f-057a-47a1-b1dc-acf4e202919e` retornou 55 hits, todos IDs já conhecidos; 11 fetches completos, 44 duplicados. Self-check focal pós-rebuild no Docker passou. O lote após a correção ainda não foi executado.
**Visto em:** [[daily/2026-12-14]]