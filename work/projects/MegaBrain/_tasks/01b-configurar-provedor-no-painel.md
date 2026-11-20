---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[01-catalogo-provedores-e-configuracao|P1 — Catálogo e configuração clara de provedores por modalidade]]"
id: mb-provider-setup-ux-20260929
title: Simplificar configuração de provedor no painel
type: subtask
status: done
priority: high
start: 2026-09-29
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - provedores
  - ux
  - integracao
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[01a-inventariar-provedores-por-modalidade|Inventariar provedores e capacidades por modalidade]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T23:51:00-03:00
---

# Simplificar configuração de provedor no painel

Project: [[MegaBrain|MegaBrain]]
Parent: [[01-catalogo-provedores-e-configuracao|P1 — Catálogo e configuração clara de provedores por modalidade]]

## Resultado esperado

Reorganizar UX de setup para explicar como obter e inserir API key, selecionar endpoint/modelo e testar credenciais sem misturar custos, modalidades ou serviços não ativos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Formulário mostra modalidade, modelo, endpoint/base URL quando aplicável e origem segura da credencial.
- [x] Ajuda distingue teste de conexão, chamada de geração e teste de qualidade; estados e erros orientam próximo passo.
- [x] Nenhuma chave é exibida em claro após salvar; teste não dispara conteúdo nem custo inesperado.

## Execução e bloqueio — 2026-09-29

- Setup agora coleta endpoint, Account ID e Hugging Face Space em campos rotulados quando aplicável; configuração JSON avançada ficou recolhida. Ajuda separa credenciais, conexão, geração e qualidade. Senha segue mascarada e preflight não gera conteúdo.
- npm run typecheck passou. Playwright abriu o painel real e confirmou campos de endpoint/Space/Account ID por modalidade; não enviei criação nem credenciais.
- Bloqueio de validação integrada: o proxy real /api/ai/routes responde 503 Integrações IA não configuradas neste ambiente porque AI_GATEWAY_ADMIN_KEY não está configurada no processo Studio; API/DB também não estão ativos neste host. Portanto não validei persistência de rota, segredo no cofre ou preflight real. Não vou substituir por mock nem gravar rota de teste. Retomar quando o ambiente MegaBrain estiver configurado/ativo.


## Retomada — 2026-10-01 23:51 -03:00

- O blocker original (API/Studio sem execução) não se aplica: Docker está ativo e API/Studio estão acessíveis; reaberta como `todo` para testar proxy/UX usando rotas existentes, sem criar credencial ou disparar geração paga.

Execução iniciada em 2026-10-01 23:51 -03:00.


## Review do painel e do contrato real — 2026-10-01 23:51 -03:00

- Studio real `GET /integracoes` → 200 (19.786 bytes); proxy `GET /api/ai/routes` → 200, 7 rotas. Sem API key enviada pelo navegador, todas as rotas exibem `unknown_cost_requires_fallback_approval=true`.
- UI separa modalidade/provider/modelo, configuração específica, credencial no cofre, preço/cota/crédito e estado; diferencia “Testar conexão” de geração/qualidade. Credencial usa input `password` e, após salvar, exibe nome/impressão digital/data; serialização remove `config` e retorna apenas metadados de credencial. Auditoria leu callsites, sem revelar credenciais.
- Não criei rota, não alterei chave, nem executei conexão/generation: evita alterar configuração ativa ou custo sem necessidade. O blocker original (ambiente inativo) deixou de existir e o fluxo atual é verificável por GET real + revisão do código.
- Sem falha no escopo. Pendência de preço/cota por rota pertence à 01c, não impede completar setup UX.

### Review final — 2026-10-01 23:51 -03:00

Critérios de setup UX aprovados; `done`. Não declara custo/rota qualificada nem o grupo 01 completo: subtarefa 01c segue aberta até preço/cota por rota e regras de consentimento estarem resolvidos.
