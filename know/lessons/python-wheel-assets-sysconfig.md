---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, python, packaging]
keywords: [pyproject, wheel, package-data, data-files, sysconfig, setuptools, cross-platform]
aliases: [python-wheel-assets-sysconfig]
---

# Wheel Python: localizar assets de interface após instalação

**Problema:** uma aplicação Python servida em loopback funcionava no checkout, mas o wheel não encontrava HTML, JavaScript, CSS e verificações quando instalada.

**Causa:** os caminhos relativos ao módulo mudam entre a árvore fonte e `site-packages`; empacotar `web` e `tests` como pacotes top-level também pode colidir com dependências do ambiente.

**Solução:** instalar assets e verificadores em `share/<nome-do-projeto>/` via `data-files`; localizar esse diretório com `sysconfig.get_path("data")`. Na árvore fonte, selecionar `web/` e `tests/` somente quando um marcador exclusivo do projeto (`pyproject.toml`) estiver presente.

**Prevenção:** inspecionar os membros do wheel, instalar em um ambiente limpo em mais de um sistema e testar a rota HTTP da interface e os verificadores pelo entry point instalado. Não assumir que sucesso do sdist garante caminhos corretos do wheel.

**Visto em:** [[daily/2026-11-07-regua-viva]] · Régua Viva.
