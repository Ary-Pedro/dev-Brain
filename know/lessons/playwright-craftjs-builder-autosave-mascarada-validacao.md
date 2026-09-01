---
type: lesson
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: human
source: ai
status: active
tags: [lesson, playwright, e2e, craftjs, builder]
keywords: [playwright, craftjs, connectors.create, copilot-builder-sync, autosave, waitForResponse, pieceName, pageTitle, race-condition, mailerweb-builder]
---

# [playwright+craftjs] Teste E2E "passa" com HTTP 200 mas o clique real foi bloqueado — autosave mascara

## Contexto

Builder do painel (Landing Pages / Templates, `frontend/src/features/builder/`) usa Craft.js.
Testando via Playwright (Docker), precisando inserir um bloco no canvas e depois clicar em
"Salvar" pra capturar a resposta HTTP real do PATCH.

## Sintomas

1. Drag-and-drop de bloco da paleta (`LeftSidebar.tsx`, `connectors.create(ref, component)`)
   usa HTML5 Drag-and-Drop nativo (dragstart/dragover/drop). Playwright `.dragTo()` só dispara
   mouse sintético — **não aciona esses eventos**, o bloco nunca é inserido.
2. Depois de trocar pro mecanismo certo (evento `copilot-builder-sync`, ver solução), o teste
   ainda mostrava um toast de erro client-side ("Nome da peça é obrigatório", depois "Título da
   página é obrigatório") no meio/fim do vídeo, mesmo com os campos sob teste corretos.
3. O teste continuava **passando** com `response.status() === 200` mesmo quando o toast de erro
   aparecia — ou seja, o HTTP 200 capturado não correspondia ao clique intencional em "Salvar".

## Causa raiz

- `copilot-builder-sync` (`InnerApp.tsx`, `handleCopilotBuilderSync` → `loadBlocksIntoEditor`,
  action `'replace'`) reconstrói o node `ROOT` do zero com só 4 props (padding/bg/width/mode) —
  **apaga qualquer prop customizada anterior do ROOT**, incluindo `pieceName` ("Nome da Peça")
  E `pageTitle` (prop separada, renderizada 2x no painel: "Endereço da Página" logo abaixo do
  Nome da Peça, e de novo em "Título da Página (SEO)" — é o MESMO campo `pageTitle`, só
  duplicado visualmente).
- `handleSaveAction` (`InnerApp.tsx`) valida `pieceName` e (em modo HTML) `pageTitle` antes de
  chamar `config.onSave` — se vazio, mostra toast de erro e **retorna sem disparar o PATCH**.
- Só que o builder também tem `AutoSaveBridge` (`Builder.tsx`) rodando um `setInterval` de 10s
  que chama `config.onAutoSave` **sem nenhuma validação** — ele salva incondicionalmente.
- Um `page.waitForResponse((resp) => resp.url().includes(id) && method PATCH/PUT)` genérico
  não distingue POR QUE motivo o PATCH disparou — ele casa com o autosave de 10s tanto quanto
  com o clique intencional. Resultado: teste "passa" com 200, mas mede o autosave, não o clique.

## Solução

1. Pra inserir bloco num builder Craft.js via Playwright sem drag-and-drop real: usar o mesmo
   evento/mecanismo que a IA/Copilot do produto já usa internamente pra montar layout
   (`window.dispatchEvent(new CustomEvent('copilot-builder-sync', { detail: { blocks: [...] } }))`)
   — é mecanismo real de produção, não hack de teste.
2. Depois desse evento, **sempre reencher TODAS as props que o ROOT reconstruído apaga antes de
   confiar em qualquer ação de save** — nesse builder são no mínimo `pieceName` e `pageTitle`
   (busque os inputs reais via UI, não sete estado direto).
3. Ao validar que um clique específico causou um efeito, não confie em `waitForResponse`
   genérico se existir autosave/polling concorrente no sistema sob teste — ou (a) desabilite o
   autosave no ambiente de teste, ou (b) confirme visualmente o resultado esperado do clique
   (toast de sucesso específico, não só "houve uma resposta 200 em algum momento").
4. Verificação quadro a quadro do vídeo gravado (ffmpeg dentro do container,
   `ffmpeg-linux -i video.webm -r <fps> frame_%03d.png`) foi o que expôs os dois bugs de harness
   — o log/status HTTP sozinho não bastava.

## Ver também

[[daily/2026-08-21]]
