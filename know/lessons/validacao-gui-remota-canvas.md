---
tags: [lesson, qa, gui-remota]
keywords: [selkies, electron, canvas, command-palette, screenshot, estado-persistido, playwright]
aliases: [validacao-gui-remota-canvas]
---

# Validar GUI remota renderizada como canvas

**Contexto:** Aplicação desktop/Electron executa em container e chega ao navegador por streaming, canvas ou vídeo, como Selkies.

**Sintoma:** A árvore de acessibilidade e o DOM do navegador mostram somente o wrapper remoto; controles internos da aplicação não possuem seletores utilizáveis.

**Causa:** O navegador recebe pixels e eventos de entrada, não a árvore DOM ou de acessibilidade da aplicação remota.

**Solução:** Combinar três evidências: executar comandos pela command palette, registrar screenshot do estado funcional e conferir arquivos/configurações persistidos. Para integrações, validar também o protocolo diretamente e testar uma operação reversível com limpeza posterior.

**Evitar futuro:** Não declarar falha de UI só porque Playwright não encontra elementos internos. Definir antes o conjunto de provas observáveis adequado à camada de streaming.

**Visto em:** [[daily/2026-09-01]] · stack [[obsidian-basename-collision]]
