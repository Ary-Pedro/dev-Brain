---
tags: [lesson, playwright, i18next, e2e]
keywords: [playwright, storageState, i18next, locale, placeholder, en-us, pt-br, timeout]
aliases: [e2e-storagestate-limpa-i18next-locale]
---

# Playwright: `storageState: { origins: [] }` zera `i18nextLng` e a UI renderiza em inglês

**Contexto:** spec Playwright que declara `test.use({ storageState: { cookies: [], origins: [] } })`
pra forçar contexto limpo (equivalente a aba anônima), rodando por cima de um projeto `setup`
(`auth.setup.js`) que grava `i18nextLng: 'pt-BR'` no localStorage junto com os tokens de auth.

**Sintoma:** teste trava com `Test timeout of 75000ms exceeded` esperando um locator por
placeholder em português (ex.: `input[placeholder="Minha Campanha"]`). Screenshot do timeout
mostra a UI renderizada em inglês ("My Campaign", "New Landing Page").

**Causa:** `storageState: { origins: [] }` sobrescreve TODO o localStorage por origin, incluindo
a chave `i18nextLng` setada pelo `setup` global — não é seletivo. Sem essa chave, o
`i18next-browser-languagedetector` cai pro idioma default do browser headless (en-US).

**Solução:** adicionar `locale: 'pt-BR'` no mesmo `test.use(...)` do spec — locale do
BrowserContext do Playwright influencia a detecção do i18next independente do localStorage.

```js
test.use({ video: 'on', storageState: { cookies: [], origins: [] }, locale: 'pt-BR' });
```

**Evitar futuro:** todo spec que zera `storageState.origins` pra simular contexto limpo deve
declarar `locale` explicitamente — não assumir que o idioma vem do setup global.
**Visto em:** [[daily/2026-08-24]] · projeto `mailerweb.panel.v2`, spec
`frontend/e2e/qa_landing_pages_form_validation.spec.js`.
