---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[09-seguranca-retencao-e-governanca-de-dados|P1/P2 — Fechar segurança, retenção e governança do acervo]]"
id: cl-auth-security-audit-20260929
title: Auditar auth, escopos, segredos e egress
type: subtask
status: done
priority: high
start: 2026-09-30T23:45:42-03:00
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - security
  - data-governance
  - retention
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T02:10:00-03:00
---

# Auditar auth, escopos, segredos e egress

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[09-seguranca-retencao-e-governanca-de-dados|P1/P2 — Fechar segurança, retenção e governança do acervo]]

## Resultado esperado

Revalidar autenticidade/escopo das API keys, credenciais de fonte, administração, browser worker, rede/SSRF/redirect e logs nos fluxos presentes.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Read/collect/admin são aplicados no servidor em todas as rotas e nenhum segredo aparece em logs/respostas.
- [x] URL descoberta não vira autorização; resolução DNS/redirect/egress cumpre política atual.
- [x] Achado crítico fecha antes de release e testes usam alvo autorizado.

## Evidência (worktree `projeto/.worktrees/collector-secops`, branch `agent/secops`, 30/09)

Commits: `a56a852`, `836aa42`, `cf8f18e`. Suíte: `uv run --frozen --extra test pytest -q -p no:cacheprovider` -> 454 passed, 26 skipped, 2 failed (só as 2 pré-existentes de `tests/test_repository.py`).

**Auth/escopo**
- Toda rota fora de `/health`, `/health/ready`, `/openapi.json`, `/docs` exige `require_scope` (`collector/api.py` por rota; `collector/resource_routes.py:13-14` no router admin). Teste novo `tests/test_access_keys.py:88` percorre o OpenAPI: anônimo -> 401 em todas; chave `read` -> 403 em admin e nas escritas.
- `collector/auth.py`: `compare_digest`, token 32-256 ASCII, escopos allowlist, chave legada nunca é admin, quota por chave.
- Respostas de erro genéricas (`api.py:488-508`); `/openapi.json` sem exemplo/segredo (já testado).

**Segredos/logs**
- ACHADO (média, corrigido): `ResolvedProvider.api_key` aparecia em `repr()` (`collector/llm_providers.py:48` agora `repr=False`).
- ACHADO (baixa, corrigido): workers de conhecimento/LLM logavam traceback com `exc_info=True` (`api.py:398,416,421,425`; `knowledge_extraction.py:186`), contra a política do próprio `api.py:507`. Agora só `error_type` em JSON. Teste: `tests/test_knowledge_extraction.py:491`.
- Restam `exc_info=True` nos workers de crawl (`api.py:280,333,337,353`): sem segredo conhecido (headers não entram na mensagem do httpx), mantidos para diagnóstico; decisão do proprietário.

**Egress/SSRF**
- Web/feeds: HTTPS 443 sem credencial/query, DNS resolvido e IP global validado, conexão no IP fixado com SNI/Host originais, `follow_redirects=False`, `trust_env=False` (`collector/web.py:98-117`, `collector/feeds.py:53-80`). Demais clientes httpx também sem redirect (`discovery.py:150,200,269`, `research_materials.py:716`).
- ACHADO (média, corrigido): `base_url` do provedor LLM só checava prefixo `https://` (`llm_providers.py:118` antes) -> aceitava `https://user:pw@`, `?key=`, `localhost`, IP privado/metadata. Agora `_public_https_base_url` (`llm_providers.py:104`). Teste: `test_knowledge_extraction.py:481`. Limite: não resolve DNS (env é do operador, não de usuário).

**Decisões para o proprietário**
1. Egress de dados para LLM externo: `LLMExtractor.extract` envia título+texto (até `COLLECTOR_LLM_MAX_CHARS`) ao provedor sem consultar `rights.usage`/`privacy.classification`/retenção do documento (`knowledge_extraction.py:121`). Severidade média/governança: definir allowlist de classificações/direitos que podem sair.
2. `/openapi.json` e `/docs` públicos (`api.py:610-626`), por design documentado; baixa.
3. Rótulo `base_url_not_https:<nome>` agora cobre também userinfo/privado; renomear exigiria ajustar consumidores.

## Review final — 2026-10-01 (orquestrador)
- **Validado:** suíte 457 passed / 26 skipped / 2 failed (só `test_repository.py`, artefato de worktree); ruff limpo; diff da secops lido (`llm_providers.py`, `knowledge_extraction.py`, `api.py`). Matriz de escopos percorre o OpenAPI (401 anônimo, 403 chave `read`).
- **Lacuna fechada na revisão:** egress sem checar privacidade (decisão 1 da secops). Agora `knowledge_extraction._egress_denied` é fail-closed: só `privacy.classification` na allowlist (`COLLECTOR_LLM_ALLOWED_CLASSIFICATIONS`, padrão `public_reference`; ausente = `unclassified` = negado) chama o LLM externo; o fallback de regras continua local. Dados reais: 3.150/3.150 documentos são `public_reference`/`reference_only` (agregado, sem texto). Testes `test_llm_egress_*`.
- **Aceito como está (baixa):** `/openapi.json` e `/docs` públicos (por design); `exc_info=True` restantes nos workers de crawl sem segredo conhecido; rótulo `base_url_not_https`.
- **Limite:** `retention_until` ainda não entra no gate de egress (acompanhar em 09b).
