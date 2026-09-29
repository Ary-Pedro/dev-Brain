---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-observability-slo-20260929"
id: "cl-local-dashboard-hardening-20260929"
title: "Endurecer UX e segurança do dashboard local"
type: "subtask"
status: "done"
priority: "high"
start: "2026-09-29"
due: ""
progress: 100
assignees: ["[[pedro cezar]]"]
tags: ["dashboard", "ux", "security", "operations", "backlog-2026-09-29"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-29T14:52:00-03:00"
updatedAt: "2026-09-29T14:52:00-03:00"
completed: "2026-09-29"
---

# Endurecer UX e segurança do dashboard local

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]

## Resultado entregue — 2026-09-29

Refeito o dashboard operacional local existente (`scripts/dashboard.py`), sem criar um SPA separado. UI em português, responsiva, com estados de carregamento/erro/dados desatualizados/vazio, atualização manual e automática compartilhada, filtro de documentos e detalhes de proveniência. Conteúdo remoto vai para `textContent`; URLs são limitadas a HTTP(S) e mídia não carrega sem clique explícito; CSP nonce, headers de segurança, logs sem query/segredos e API key mantida apenas no servidor.

Restringi o bind a loopback, HTTP do upstream somente a `localhost`/IP de loopback e rejeitei porta inválida; upstream remoto precisa de HTTPS. Corrigi a janela de corrida da atualização manual. README registra limites e configuração. O benchmark sintético de busca com escrita no banco foi removido e permanece separado do benchmark real P9.

## Evidência observada

- CI: `417 passed, 26 skipped, 1 warning`; aviso preexistente de depreciação Starlette/httpx em `fastapi.testclient`.
- Ruff, `py_compile`, `scripts/check_repository.py` e detector Impeccable passaram (`[]`).
- Playwright no dashboard real: página renderiza sem erros de console; desktop 1440px e móvel 390px sem overflow horizontal; botão `Atualizar` chama endpoint local e recebe `202`; chave de teste não aparece no HTML.
- A API local estava indisponível (`127.0.0.1:8020`, conexão recusada). Portanto, estado de erro foi comprovado; estado conectado, amostra real, stale com dados reais e diálogo de detalhe não foram comprovados nesta sessão.
- API e banco não foram iniciados; nenhuma coleta, migration, gravação ou fixture foi feita.

## Critérios concluídos

- [x] Corrigir XSS por interpolação dinâmica e limitar URLs ativas.
- [x] Impedir exposição do painel/admin API key fora de loopback e proteger transporte remoto.
- [x] Compartilhar polling, evitar polling por cliente, tratar indisponibilidade e apresentar recuperação explícita.
- [x] Entregar layout responsivo, rótulos acessíveis, foco, filtro e atualização manual.
- [x] Documentar funcionamento e validar código/HTML/estado real de indisponibilidade.

## Limite de escopo

Esta tarefa fecha UX/segurança do dashboard operacional existente, não cria produto web completo nem conclui gates P0–P9. Aceitação positiva com dados reais depende de API, banco e corpus autorizados ativos; tarefas de runtime, dados e release continuam abertas.
