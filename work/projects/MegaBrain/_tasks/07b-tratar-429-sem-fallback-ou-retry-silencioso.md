---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-reliability-quality-audit-20260929"
id: "mb-429-recovery-20260929"
title: "Tratar 429 e recovery sem fallback silencioso"
type: "subtask"
status: "in-progress"
priority: "high"
start: "2026-09-29"
due: ""
progress: 75
assignees: ["[[pedro cezar]]"]
tags: ["arquitetura", "performance", "confiabilidade", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-provider-inventory-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T22:40:00-03:00"
---

# Tratar 429 e recovery sem fallback silencioso

Project: [[MegaBrain|MegaBrain]]
Parent: [[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]

## Resultado esperado

Validar comportamento do provider real após 429; representar cooldown da conta/conexão física, preservar Retry-After e exigir escolha humana para outra rota.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Implementação parcial local registrada abaixo; ainda sem validação runtime.

## Critérios de aceite

- [ ] UI/API/worker mostram mesma identidade limitada e tempo restante; não disparam geração automática no cooldown.
- [ ] Preflight não limpa falha de geração nem é reportado como geração comprovada.
- [ ] Uma rota diferente só é chamada depois de escolha/consentimento explícitos e seu custo/quota são conhecidos ou aceitos.

## Implementação parcial — 2026-09-29

- Gateway texto/imagem/vídeo interrompe tentativa após 429; Groq/Pollinations e Cloudflare texto não repetem nem trocam conta; Cloudflare imagem não repete nem muda conta. Vídeo interrompe também ao esgotar quota ZeroGPU e não troca token silenciosamente.
- `Retry-After` agora é propagado até telemetria/cooldown, incluindo exceções encapsuladas; preflight registra cooldown sem zerar falha de geração.
- 97 regressões focadas e Ruff passam localmente. O fail-fast cobre a execução atual; uma nova requisição ainda pode selecionar outra rota elegível automaticamente após o cooldown filtrar a primeira. API/worker/Studio não estavam ativos; sincronização visual/runtime e consentimento explícito persistente seguem sem comprovação/implementação. Ver `makesure/megabrain/05-comparacao/relatorios/IMPLEMENTACAO-429-E-PROVEDORES-2026-09-29.md`.

## Falha real descoberta — 2026-09-30

- Workflow iniciado explicitamente em Cloudflare usou Groq por perda de `llm_route` na desserialização Temporal (união `PipelineActivityInput | PipelineActivityRoutedInput`). Groq respondeu 429. Não houve fallback intencional, mas houve troca silenciosa efetiva de rota: P0 de contrato/custo. Corrigida ordem da união e obrigatório o campo `llm_route` no payload novo; teste de payload Temporal local passa. A validação runtime pós-restart ainda é necessária antes de concluir.

## Revalidação de rota — 2026-09-30 21:45

- Após reiniciar o worker com a correção da união Temporal, novo workflow para a ideia 263 entrou em roteirização. Telemetria real registrou chamadas 463–468 exclusivamente em `text-cloudflare-brain2`; nenhuma tentativa Groq após o restart. O primeiro workflow anterior preserva falha 429 Groq no histórico. Gate da rota explícita passou no runtime; qualidade final e espelhamento completo de cooldown no Studio ainda não passaram.

## Cooldown expirado e prova real — 2026-09-30 22:40 -03:00

- API `/workflows/create-content` rejeitava `circuit_state=open` mesmo após `cooldown_until` vencido; `_has_configured_text_route` no worker repetia o bloqueio. Corrigidos ambos para permitir só a probe após expiração; router mantém claim atômico half-open. Testes de cooldown ativo/vencido passaram.
- Prova runtime: requisição brain2 foi aceita após prazo, sem trocar de rota, e recebeu novo 429 do próprio provider; workflow terminou sem roteiro e sem fallback. Brain1 foi escolha explícita separada e retornou conteúdo fora do contrato. Rota/cooldown ainda não estão espelhados integralmente na UI; manter `in-progress`.
