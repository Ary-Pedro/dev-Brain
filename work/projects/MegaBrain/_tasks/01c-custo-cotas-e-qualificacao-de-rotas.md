---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-provider-catalog-20260929"
id: "mb-provider-cost-qualification-20260929"
title: "Exibir custo, cotas e qualificação real das rotas"
type: "subtask"
status: "in-progress"
priority: "high"
start: "2026-09-30"
due: ""
progress: 70
assignees: ["[[pedro cezar]]"]
tags: ["provedores", "ux", "integracao", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-provider-inventory-20260929", "mb-provider-setup-ux-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-01T22:25:00-03:00"
---

# Exibir custo, cotas e qualificação real das rotas

Project: [[MegaBrain|MegaBrain]]
Parent: [[01-catalogo-provedores-e-configuracao|P1 — Catálogo e configuração clara de provedores por modalidade]]

## Resultado esperado

Manter informação comercial por rota, não rótulos globais de gratuito/pago. Resolver informações desconhecidas antes de uso que possa custar dinheiro.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Preço, cota, crédito de teste e limites variáveis são dados separados, com fonte e última verificação.
- [ ] Rota com preço desconhecido não é chamada até consentimento explícito, por operação.
- [ ] Teste real registra provedor/modelo, resultado, custo quando obtível e artefato produzido sem vazar segredos.

## Auditoria e correção parcial — 2026-10-01 17:06 -03:00

- Runtime real: sete rotas configuradas (3 texto, 3 imagem, 1 vídeo); todas têm preço e quota `unknown`. Brain2/Groq degradadas, brain1 teve resposta técnica observada, mas roteiro gerado não passou gate; vídeo Pollinations só conexão verificada. Não atribuir preço zero ou qualidade aprovada.
- Dois workflows narrativos reais exigiram autorização explícita de custo variável por operação; brain2 retornou 429 e brain1 retornou estrutura editorial insuficiente. Nenhum artefato de roteiro novo foi persistido como aprovado.
- Painel tinha risco de sobrescrever declaração comercial existente com valores nulos: formulário sempre abria vazio. Agora carrega preço/quota atuais antes da edição e remonta após atualização; label de saúde deixou de chamar resposta técnica de “sucesso” sem evidência de qualidade. Commit `ac37279`, build Next de produção passou, `/integracoes` 200.
- Ainda faltam fonte/data de verificação para preço, crédito de teste e limites variáveis separados, além de obter cotas reais por conta/provider. Manter `in-progress`; sem preencher valores comerciais sem evidência.

## Preço, cota e crédito separados — 2026-10-01 22:25 -03:00

- `0d9f97e`: contrato comercial por rota agora guarda preço, cota e crédito de teste em campos distintos; cada valor pode ter URL HTTPS da fonte e data de registro no servidor. UI carrega valores existentes e exibe fontes/datas sem alegar verificação automática; input inválido é rejeitado com 422. Regra de custo desconhecido permanece.
- Suíte MegaBrain: 796 passed/54 skipped; Ruff e build Next de produção passaram. API e Studio reconstruídos no Docker: `/health` 200, `/integracoes` 200, rota real MegaBrain→Collector `/v2/research/categories` 200. HTTP real `GET /ai/routes` 200 expôs os 3 campos; `PATCH /ai/routes/{id}/commercial` com fonte HTTP insegura retornou 422 sem alteração. Sete rotas reais continuam com preço/crédito `unknown`; não inventamos preços nem crédito.
- **Ainda aberto:** consultar fonte comercial oficial de cada rota/modelo e qualificar cota/saldo da conta real; executar geração com consentimento e registrar custo/artefato por operação. Não marcar `done` nem presumir “grátis”.
- Entrega Git: commits locais em `agent/backlog-loop`; `git push` foi rejeitado pela política de execução (`approval required by policy`, `AskForApproval=Never`). Não pedir nova permissão nem alegar push remoto.
