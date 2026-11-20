---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[04-producao-audiovisual-ate-mp4|P1 — Fechar produção audiovisual real até MP4 validado]]"
id: mb-audio-video-formats-20260929
title: Definir saída áudio/vídeo para formatos sem elenco
type: subtask
status: done
priority: medium
start: 2026-10-02
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - video
  - midia
  - mp4
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T08:23:00-03:00
---

# Definir saída áudio/vídeo para formatos sem elenco

Project: [[MegaBrain|MegaBrain]]
Parent: [[04-producao-audiovisual-ate-mp4|P1 — Fechar produção audiovisual real até MP4 validado]]

## Resultado esperado

Permitir formato legítimo sem personagem ou música: narração, falas como texto de tela, coletânea visual ou imagens com trilha/narração conforme perfil.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Formato define áudio/narração/legendas como obrigatório, opcional ou ausente e informa o que será renderizado.
- [x] Nenhum gate universal exige elenco ou trilha se o formato não precisa deles.
- [x] A saída ainda tem unidade editorial e instrução suficiente para produzir cenas coerentes.

## Entrega e review — 2026-10-02

A regra de saída sem elenco/voz obrigatórios ficou integrada ao contrato de modos, sem criar outra matriz duplicada:

- `docs/content-mode-contracts.md`: música/personagem/diálogo/universo conforme profile/mode; sem importação automática de `short_45s` para modo não narrativo.
- `docs/vlog-and-visual-compilation-modes.md`: plano visual ordenado e áudio selecionável entre narração, fala, legendas, ambiente, música ou silêncio; CTA/fechamento por escolha; assets e etapa de produção explícitos.
- `docs/factual-news-mode.md`: falas/legendas/fontes factualizadas por alegação, gate distinto de elenco ficcional.
- README aponta claramente que specs são planejamento, não endpoints entregues.

Review dos callsites/documentos presentes (`docs/script-contract.md`, `workers/megabrain/story/script_contract.py`, profiles builtin): `cast_mode=none` já proíbe personagens e `dialogue_mode=narration_only` remove fala; música consta opcional. Mas o contrato atual ainda exige universo, arco causal, cenas narrativas e conclusão em todo profile e o formato API é somente `short_45s`. Assim, essas configurações suportam história narrada sem elenco, mas **não habilitam montagem/coletânea sem arco ficcional no runtime**. O novo contrato desenha a saída desejada sem declarar produção implementada.

1. **Áudio/narração/legendas required/optional/absent e render esperado — atendido no design**, por estratégia explícita no modo e plano de mídia.
2. **Nenhum gate universal exige elenco/trilha — atendido no modelo alvo**, sem alterar os gates narrativos existentes.
3. **Unidade editorial e instrução de cena/plano — atendido no contrato**, com sequência e duração/asset/transição/texto/áudio; saída só é entregue após render/QC real.

Validação: links locais entre README/docs, leitura do script contract e profiles existentes, `git diff --check`. Nenhum render/asset foi simulado. É tarefa de definição; os modos continuam indisponíveis até implementação e teste audiovisual real.
