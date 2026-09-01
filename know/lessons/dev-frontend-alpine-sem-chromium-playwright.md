---
tags: [lesson, docker, playwright, e2e]
keywords: [playwright, chromium, executablePath, alpine, docker-compose, docker-compose.e2e.yml, ms-playwright]
aliases: [dev-frontend-alpine-sem-chromium-playwright]
---

# Rodar Playwright pelo container `frontend` (node:22-alpine) falha: chromium não existe em `/usr/bin/chromium`

**Contexto:** `frontend/playwright.config.js` fixa
`executablePath: process.env.PLAYWRIGHT_CHROMIUM_EXECUTABLE_PATH || '/usr/bin/chromium'` no
Linux. Isso funciona no container `frontend` (imagem alpine que instala chromium via apk nesse
path), mas o projeto também tem um serviço dedicado `docker-compose.e2e.yml` (`playwright`,
imagem `mcr.microsoft.com/playwright:vX-jammy`) que roda a suíte oficial.

**Sintoma:** `Error: browserType.launch: Failed to launch chromium because executable doesn't
exist at /usr/bin/chromium` ao rodar
`docker compose -f docker-compose.yml -f docker-compose.e2e.yml run --rm playwright npx
playwright test ...` — a imagem oficial do Playwright não tem chromium nesse path, ela guarda
os browsers em `/ms-playwright/chromium-<versão>/chrome-linux64/chrome`.

**Solução:** sobrescrever a env var no `run`:

```bash
docker compose -f docker-compose.yml -f docker-compose.e2e.yml run --rm \
  -e PLAYWRIGHT_CHROMIUM_EXECUTABLE_PATH=/ms-playwright/chromium-<versao>/chrome-linux64/chrome \
  playwright npx playwright test <spec>
```

Descobrir a versão certa dentro da imagem, se mudar:
```bash
docker run --rm --entrypoint sh mcr.microsoft.com/playwright:vX-jammy \
  -c "find /ms-playwright -maxdepth 2 -iname chrome"
```

**Evitar futuro:** ao rodar E2E localmente, preferir o serviço dedicado
`docker-compose.e2e.yml` (é o runner oficial, mais próximo do CI) em vez do container
`frontend` — mas sempre passar `PLAYWRIGHT_CHROMIUM_EXECUTABLE_PATH` explícito, já que o config
do projeto assume o path do alpine por padrão.

**Visto em:** [[daily/2026-08-24]] · projeto `mailerweb.panel.v2`.
