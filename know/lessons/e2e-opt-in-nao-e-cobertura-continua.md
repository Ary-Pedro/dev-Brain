---
tags: [lesson, qa]
keywords: [playwright, e2e, opt-in, test-skip, ci, cobertura, release-readiness]
aliases: [e2e-opt-in-nao-e-cobertura-continua]
---

# Spec E2E opt-in não é cobertura contínua

**Contexto:** Projetos com muitas specs Playwright, sobretudo jornadas LIVE que consomem serviços reais ou dependem de fixtures.
**Sintoma:** A contagem de arquivos transmite alta cobertura, mas boa parte dos testes só roda com flags, pula sem dados e não participa do CI.
**Causa:** Inventário de testes foi tratado como evidência de execução; não se distinguiu spec existente, elegível, executada e aprovada.
**Solução:** Relatar separadamente total de specs, condicionais/skips, conjunto obrigatório do CI e último resultado. Manter ao menos um smoke determinístico, sem dependência de seed pré-existente, como gate contínuo.
**Evitar futuro:** Critério de release deve citar comando, ambiente, quantidade realmente executada e resultado; nunca apenas “há N testes”.
**Visto em:** [[daily/2026-09-07]] · stack [[software-quality]]
