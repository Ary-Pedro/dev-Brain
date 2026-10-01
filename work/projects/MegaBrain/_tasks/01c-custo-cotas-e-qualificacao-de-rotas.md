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
progress: 35
assignees: ["[[pedro cezar]]"]
tags: ["provedores", "ux", "integracao", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-provider-inventory-20260929", "mb-provider-setup-ux-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-01T17:45:00-03:00"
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

## Auditoria e correção parcial — 2026-10-01 17:45 -03:00

- Runtime real: sete rotas configuradas (3 texto, 3 imagem, 1 vídeo); todas têm preço e quota `unknown`. Brain2/Groq degradadas, brain1 teve resposta técnica observada, mas roteiro gerado não passou gate; vídeo Pollinations só conexão verificada. Não atribuir preço zero ou qualidade aprovada.
- Dois workflows narrativos reais exigiram autorização explícita de custo variável por operação; brain2 retornou 429 e brain1 retornou estrutura editorial insuficiente. Nenhum artefato de roteiro novo foi persistido como aprovado.
- Painel tinha risco de sobrescrever declaração comercial existente com valores nulos: formulário sempre abria vazio. Agora carrega preço/quota atuais antes da edição e remonta após atualização; label de saúde deixou de chamar resposta técnica de “sucesso” sem evidência de qualidade. Commit `ac37279`, build Next de produção passou, `/integracoes` 200.
- Ainda faltam fonte/data de verificação para preço, crédito de teste e limites variáveis separados, além de obter cotas reais por conta/provider. Manter `in-progress`; sem preencher valores comerciais sem evidência.
