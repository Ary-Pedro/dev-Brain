---
tags: [lesson, playwright, craft-js, landing_pages, manual-qa]
keywords: [playwright, craft.js, builder, manual-check, screenshot-walkthrough, landing-pages, form-validation]
aliases: [craft-js-playwright-manual-builder-check]
---

# Script manual (não-framework) pra validar o builder Craft.js passo a passo

**Contexto:** quando um E2E automatizado (Playwright `test.describe`) mascara o
comportamento real do builder (autosave, drag-and-drop nativo, ordem de eventos),
vale rodar um script Node solto — sem `test()`, sem assertions — que só navega
como um humano e tira screenshot após cada ação, pra inspecionar visualmente
o que a UI realmente fez.

**Sintoma:** teste automatizado passa/falha de forma inconsistente ou o motivo
do falso-positivo/negativo não fica claro só lendo o log — precisa "ver" a tela
em cada etapa.

**Solução:** script standalone via `require('playwright')` (não usa fixtures do
projeto), login real na UI, cria LP via modal real, abre o builder pelo card
("Abrir Construtor"), clica no form padrão do canvas (já vem populado, não
precisa arrastar bloco), inspeciona o `<select>` de lista e o input de URL,
salva e captura o PATCH real via `page.waitForResponse`. Screenshot numerado
após cada passo em `OUT` (ex.: `frontend/e2e/qa-evidence/manual-check/`).

Rodar dentro do container frontend (chromium do playwright já instalado lá):

```bash
docker compose exec -T frontend node frontend/manual_ac1.cjs
```

```js
// Manual step-by-step walkthrough of AC-1, no test framework, just observation.
// Real browser, real login, screenshot after every action.
const { chromium } = require('playwright');

const BASE = 'http://127.0.0.1:3000';
const EMAIL = 'pedro.souza@mailerweb.com.br';
const PASSWORD = 'Senha@123';
const OUT = '/app/e2e/qa-evidence/manual-check';

(async () => {
  const browser = await chromium.launch({
    executablePath: '/usr/bin/chromium',
    args: ['--no-sandbox', '--disable-setuid-sandbox', '--disable-dev-shm-usage', '--disable-gpu'],
  });
  const context = await browser.newContext();
  const page = await context.newPage();
  const responses = [];
  page.on('response', async (res) => {
    if (res.url().includes('/api/v1/landing-pages/') && ['PATCH', 'POST'].includes(res.request().method())) {
      responses.push(`${res.request().method()} ${res.url()} -> ${res.status()}`);
    }
  });

  let step = 0;
  const shot = async (label) => {
    step += 1;
    const name = `${String(step).padStart(2, '0')}_${label}.png`;
    await page.screenshot({ path: `${OUT}/${name}`, fullPage: true });
    console.log('SHOT', name);
  };

  await page.goto(`${BASE}/login`, { waitUntil: 'domcontentloaded' });
  await shot('login_page');

  await page.locator('#login-email').click();
  await page.locator('#login-email').fill(EMAIL);
  await page.locator('#login-password').click();
  await page.locator('#login-password').fill(PASSWORD);
  await shot('login_filled');

  await Promise.all([
    page.waitForURL((url) => !url.pathname.includes('/login'), { timeout: 20000 }),
    page.locator('button[type="submit"]').click(),
  ]);
  await page.waitForTimeout(1500);
  await shot('after_login');

  // create a fresh landing page via UI
  await page.goto(`${BASE}/landing-pages/create`, { waitUntil: 'domcontentloaded' });
  await page.waitForTimeout(1500);
  await shot('create_lp_modal');

  const titleInput = page.locator('input[placeholder="Minha Campanha"]');
  await titleInput.click();
  await titleInput.fill('MANUAL-CHECK-AC1');

  const slugInput = page.locator('input[placeholder="my-campaign"]');
  await slugInput.click();
  await slugInput.fill(`manual-check-ac1-${Date.now()}`);
  await shot('title_filled');

  const createBtn = page.locator('button', { hasText: 'Salvar' });
  await Promise.all([
    page.waitForURL((url) => url.pathname.includes('/builder/'), { timeout: 20000 }).catch(() => {}),
    createBtn.click(),
  ]);
  await page.waitForTimeout(2500);
  await shot('builder_opened');
  console.log('URL after create-save:', page.url());

  console.log('URL after create:', page.url());
  console.log('RESPONSES SO FAR:', JSON.stringify(responses, null, 2));

  // list view, not builder — click the created card to actually open the builder
  if (!page.url().includes('/builder/')) {
    const card = page.locator('div.rounded-lg, div', { hasText: 'MANUAL-CHECK-AC1' }).last();
    await card.hover();
    await page.waitForTimeout(300);
    const openBuilderBtn = page.getByText('Abrir Construtor').last();
    await openBuilderBtn.click();
    await page.waitForURL((url) => url.pathname.includes('/builder/'), { timeout: 15000 }).catch(() => {});
    await page.waitForTimeout(2000);
    await shot('builder_opened_via_card_click');
    console.log('URL after card click:', page.url());
  }

  // A LP nova já vem com um form padrão pronto no canvas (Nome/E-mail/WhatsApp/Enviar)
  // — nao precisa arrastar bloco nenhum. Clica direto nele pra abrir o painel do bloco.
  const formOnCanvas = page.locator('form').first();
  const formVisible = await formOnCanvas.isVisible().catch(() => false);
  console.log('FORM VISIBLE ON CANVAS (default, no drag needed):', formVisible);

  if (formVisible) {
    await formOnCanvas.click({ position: { x: 10, y: 5 } });
    await page.waitForTimeout(1500);
    await shot('form_selected_panel_open');

    const listSelect = page.locator('select').filter({ has: page.locator('option', { hasText: /Nenhuma lista/i }) }).first();
    const listVisible = await listSelect.isVisible().catch(() => false);
    if (listVisible) {
      const defaultValue = await listSelect.inputValue();
      console.log('DEFAULT LIST SELECT VALUE (should be empty/none):', JSON.stringify(defaultValue));
      await shot('list_select_default_state');
    } else {
      console.log('LIST SELECT NOT FOUND — panel may differ from automated test assumption');
    }

    const urlInput = page.getByPlaceholder(/https:\/\/\.\.\. ou/i);
    const urlVisible = await urlInput.isVisible().catch(() => false);
    if (urlVisible) {
      await urlInput.click();
      await urlInput.fill('https://example.com/obrigado');
      await shot('action_url_filled');
    }

    const saveButton = page.getByRole('button', { name: /^Salvar$|^Save$/ }).first();
    const respPromise = page.waitForResponse(
      (resp) => resp.url().includes('/landing-pages/') && resp.request().method() === 'PATCH',
      { timeout: 15000 }
    ).catch((e) => ({ error: e.message }));
    await saveButton.click();
    const resp = await respPromise;
    if (resp && resp.status) {
      console.log('MANUAL SAVE RESULT (real drag, no list linked): HTTP', resp.status());
    } else {
      console.log('MANUAL SAVE RESULT: no PATCH captured ->', resp);
    }
    await page.waitForTimeout(3000);
    await shot('after_save_final');
  }

  await browser.close();
})();
```

**Evitar futuro:** manter esse script fora do runner Playwright oficial (não é
`*.spec.js`, não roda no CI) — é ferramenta de inspeção manual pontual, não
substitui o E2E automatizado.
**Visto em:** [[daily/2026-08-24]] · relacionado
[[../corrections/mailerweb-docstrings|padrão de docstring]] ·
sessão de QA de `landing_pages` (validação de formulário sem lista/destino).
