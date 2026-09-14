---
tags: [lesson, integrations, frontend]
keywords: [adapter, credentials, readiness, end-to-end, workflow]
aliases: [conexao-pendente-nao-e-adapter-ausente]
---

# Conexão pendente não é adapter ausente

**Contexto:** usuário quer frontend de ponta a ponta e conectar serviços depois.
**Sintoma:** catálogo sugere que basta token mesmo quando serviço não possui adapter ou contrato de escrita.
**Causa:** confundir formulário disponível, credencial salva, endpoint implementado e execução observada.
**Solução:** mapear capacidade → dono do serviço → contrato de leitura/escrita → campos de credencial → preflight → execução real. Distinguir `adapter_required`, configuração ausente, conexão não testada e sucesso observado. Não criar formulário que guarda segredo em lugar não consumido.
**Evitar futuro:** frontend pronto exige ação conectada a backend real, inclusive estado de falha/cancelamento/invalidação. Placeholder ou botão desabilitado não fecha requisito. Reserva zero de uma prévia não autoriza custos de outro estágio.
**Visto em:** [[daily/2026-09-13]] · MegaBrain/collector
