---
type: note
scope: mailerweb
repo_path: ~/devSpace/mailerWeb/mailerweb-brain
brain_policy: mailerweb-brain-ref
write_policy: read-only
audience: ai
source: human
status: active
confidence: high
last_verified: 2026-07-30
token_policy: summary-first
tags: [map, projeto, mailerweb, read-only, vault]
---

# mailerweb-brain — mapa do projeto

> 🔒 **SOMENTE LEITURA** (git da empresa). Nunca criar/editar/commitar nada dentro de `~/devSpace/mailerWeb/mailerweb-brain`. Ver [[_mailerweb-access]] · ADR [[0001-dois-cerebros-mailerweb-readonly]].
> É o **cérebro de domínio** do universo MailerWeb (o ONDE/regra de negócio), não um repo de código. Consultar via agent [[mailerweb-bridge]].

## O que é

Vault Obsidian de **markdown** (~44 `.md`, ~17.677 palavras) — apps, fluxos, eventos, regras de negócio do MailerWeb. Companion do [[mailerweb-panel-v2]] (o código).

## Estrutura de código (grafo) — limitação

Não há grafo AST útil para este vault Markdown. O `build-all.sh` não inclui mais `mailerweb-brain`: AST encontrava apenas configuração do Obsidian, não conhecimento de domínio.

> Conteúdo é consultado via [[mailerweb-bridge]] (read-only). Caso um mapa semântico volte a ser necessário, gerar fora do repo fonte conforme [[graphify-readonly-repo-scratch-pattern]].

## Roteamento

Domínio MailerWeb → **[[mailerweb-bridge]]** (lê este vault, read-only). Padrão de engenharia → `know/`. Nunca duplicar conteúdo daqui no dev-Brain. Regra completa em [[routing]].

---
Voltar ao [[00-index]].
