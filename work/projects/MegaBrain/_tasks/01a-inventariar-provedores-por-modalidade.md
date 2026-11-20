---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[01-catalogo-provedores-e-configuracao|P1 — Catálogo e configuração clara de provedores por modalidade]]"
id: mb-provider-inventory-20260929
title: Inventariar provedores e capacidades por modalidade
type: subtask
status: done
priority: high
start: 2026-09-29
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - provedores
  - ux
  - integracao
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T11:55:00-03:00
---

# Inventariar provedores e capacidades por modalidade

Project: [[MegaBrain|MegaBrain]]
Parent: [[01-catalogo-provedores-e-configuracao|P1 — Catálogo e configuração clara de provedores por modalidade]]

## Resultado esperado

Levantar as rotas realmente implementadas e os provedores principais que podem ser configurados para texto, imagem, áudio e vídeo. Diferenciar produto/serviço externo, adapter de protocolo e rota ativa; identificar Pollinations WAN (vídeo) como preço desconhecido/não chamada até validação.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Inventário baseado em código e documentação oficial do provedor; inclui data e links oficiais de preço/quota, com custo desconhecido onde a tarifa depende de conta/modelo.
- [x] Cada item é marcado por modalidade e operação concreta (LLM JSON, imagem, TTS, vídeo, composer local).
- [x] OmniRoute não é listado como integração ativa; compatibilidade genérica OpenAI-compatible consta somente porque adapter texto JSON existe.

## Execução e evidência — 2026-09-29

- Inventário salvo em `docs/ai-provider-inventory-2026-09-29.md` e referenciado no README. Separados adapters executáveis, TTS local/remoto fora do catálogo, stubs, fallback AI Horde legado, protocolo OpenAI-compatible e composer local.
- Fontes oficiais verificadas por HTTP GET; páginas acessíveis retornaram 200. GitHub expirou no limite de 12s para Pocket/Piper; links permanecem identificados como não verificados. Nenhum provider de geração foi chamado.
- Revisão inicial contra call sites de `catalog.py`, `readiness.py`, `script_gen.py`, `imagegen.py`, `video_broker.py`, `voice/registry.py` e `musicgen.py`; validação de consistência documental e `git diff --check` passaram. A revisão final permanece junto ao grupo, antes de marcar qualquer subtarefa `done`.

## Review final — 2026-10-01 (orquestrador)
Reconferido contra o código em `agent/backlog-loop`: `PaidStubAdapter` com `enabled=False` (`voice/adapters/_stub.py:24`); adapter `pollinations_wan_fast` presente e marcado `paid_preview` (`media/video_broker.py:63`); adapters Cloudflare/Groq no catálogo (`ai_gateway/catalog.py`); `OmniRoute` não aparece em nenhum `.py` e o doc o declara não-integração; 17 links oficiais no inventário; referência no README e guia `docs/ai-provider-openai-compatible.md` existentes. Nenhuma chamada a provider foi feita. Aprovado.
