---
name: a11y
description: Auditoria e aplicação de acessibilidade (WCAG) em UI — HTML semântico, teclado, foco, contraste, formulários, aria-live, prefers-reduced-motion. Use ao construir/revisar interface, ou quando o usuário cita "acessibilidade", "a11y", "WCAG", "leitor de tela", "teclado". Leia ~/devSpace/dev-Brain/know/frontend.md antes. Acessível não é extra — é o caminho comum (teclado, leitor, baixa visão).
---

# /a11y — auditoria de acessibilidade (WCAG)

Antes: `~/devSpace/dev-Brain/know/frontend.md`. Semântica nativa primeiro; ARIA só quando o HTML não cobre.

## Checklist (rodar na tela/componente)
- **Semântica:** `button` p/ ação, `a[href]` p/ navegação, `nav/main/header`, heading em ordem (h1→h2). Sem `div` clicável.
- **Teclado:** tudo operável sem mouse; ordem de tab lógica; **foco visível** (não remover outline sem substituir); sem trap; Esc fecha modal.
- **Form:** todo input com `label` associado (`for`/`id`); erro ligado por `aria-describedby`; agrupar com `fieldset/legend`; `autocomplete`.
- **Feedback assíncrono:** `aria-live` (polite/assertive) p/ toast/validação/loading; foco move pro resultado quando faz sentido.
- **Visual:** contraste ≥ 4.5:1 (texto) / 3:1 (UI/ícone grande); não comunicar só por cor; respeitar `prefers-reduced-motion`; zoom 200% sem quebrar.
- **Mídia:** `alt` descritivo (ou `alt=""` decorativo); legenda em vídeo; ícone-botão com `aria-label`.

## Saída
Tabela: critério WCAG · onde falha (componente/linha) · severidade · correção mínima. Priorize bloqueador de teclado/leitor (impede uso) sobre nit visual. Verifique no DOM real, não no design.
