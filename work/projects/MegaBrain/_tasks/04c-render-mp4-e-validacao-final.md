---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[04-producao-audiovisual-ate-mp4|P1 — Fechar produção audiovisual real até MP4 validado]]"
id: mb-final-render-validation-20260929
title: Renderizar e inspecionar MP4 final real
type: subtask
status: blocked
priority: high
start: ""
due: ""
progress: 10
assignees:
  - "[[pedro cezar]]"
tags:
  - video
  - midia
  - mp4
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[04b-midia-por-cena-e-gates-de-producao|Fechar mídia por cena, revisão e invalidação de gates]]"
  - "[[03c-produzir-um-roteiro-real-aprovado|Concluir uma história real até roteiro aprovado]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T23:49:00-03:00
---

# Renderizar e inspecionar MP4 final real

Project: [[MegaBrain|MegaBrain]]
Parent: [[04-producao-audiovisual-ate-mp4|P1 — Fechar produção audiovisual real até MP4 validado]]

## Resultado esperado

Produzir vídeo novo a partir de roteiro aprovado e assets permitidos, baixar o artefato final, validar metadados e observar o conteúdo visual/auditivo.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] MP4 baixável abre e passa ffprobe: codec, resolução, duração, áudio e consistência das cenas atendem perfil.
- [ ] Pessoa revisa vídeo completo; texto/cenas não expõem fonte como produto final nem artefatos de referência indevidos.
- [ ] Não publicar automaticamente. Status “entregue” depende de render atual, QC técnico e aceite humano.


## Tentativa real e impedimento — 2026-10-01 23:49 -03:00

- Seguindo Todo → In-progress, verifiquei somente agregados read-only da base MegaBrain em Docker. `scripts`: 12 drafted, 1 gated, **0 approved**; `shot_assets=0`, `direction_audio_assets=0`, `direction_final_runs=0`. Há vídeos legados (`rendered=3`, `failed=1`), mas nenhum é evidência de nova produção aprovada desta tarefa.
- `04c` depende de roteiro realmente aprovado e de assets permitidos (`03c`/`04b`); não existe entrada válida para renderizar. A única rota WAN cadastrada permanece com custo/quota unknown e sem geração, então não chamei provider nem fabriquei imagem/roteiro.
- **Status blocked.** Reabrir quando houver roteiro aprovado no fluxo real e visuais/áudio com origem e autorização registrados. Não produzir/publicar vídeo artificialmente para satisfazer contador.
