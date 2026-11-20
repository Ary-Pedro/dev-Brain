---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[01-catalogo-provedores-e-configuracao|P1 — Catálogo e configuração clara de provedores por modalidade]]"
id: mb-provider-cost-qualification-20260929
title: Exibir custo, cotas e qualificação real das rotas
type: subtask
status: blocked
priority: high
start: 2026-09-30
due: ""
progress: 85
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
  - "[[01b-configurar-provedor-no-painel|Simplificar configuração de provedor no painel]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T04:01:00-03:00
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

## Rechecagem oficial dos modelos ativos — 2026-10-02 01:03 -03:00

- Runtime live consultado com escopo admin sem imprimir credencial: 7 rotas permanecem com `pricing`, `quota` e `trial_credit` todos `unknown`: Cloudflare Llama 3.3 70B (2 texto), Cloudflare Flux.2 Klein 4B (2 imagem), Groq GPT-OSS 120B (1 texto), Pollinations zimage (1 imagem), Pollinations wan-fast (1 vídeo). Enabled/configurada não quer dizer custo/conta qualificado.
- Fontes oficiais abertas sem autenticação: Cloudflare Workers AI pricing/limits; Groq models/rate-limits; Pollinations API docs. Foram registrados no inventário (docs) em 02/10: preços públicos do Cloudflare Llama (`$0.293/M input`, `$2.253/M output`), Flux Klein 4B (`$0.000059/input tile` e `$0.000287/output tile`, 512×512), e Groq GPT-OSS-120B (`$0.15/M input`, `$0.60/M output`). Groq publica Free Plan `30 RPM`, `1K RPD`, `8K TPM`, `200K TPD`; os limites efetivos da organização são consultados na conta e continuam desconhecidos. Pollinations docs não expõem tarifa/quota utilizável no conteúdo público acessível; deixado `unknown`.
- Preços públicos têm unidade múltipla ou variável; não podem ser reduzidos fielmente ao escalar `pricing.amount`. Saldo/crédito de teste da conta, plano, cobrança real por operação e cotas efetivas não foram exibidos por fonte pública; mantidos como `unknown`, guard de consentimento continua. Não fiz chamada de geração paga nem aleguei artefato.
- Validação segura: a checagem HTTP foi `GET` só em documentação oficial. Não houve acesso a portal autenticado, alteração de cotas/comerciais nem chamada de geração. Critério de fonte/data avançou no inventário; ainda não satisfeito no cadastro/UI por rota nem na qualificação do saldo/geração.
- A UI `/integracoes` agora mostra preços públicos oficiais por modelo quando correspondem exatamente à rota (Cloudflare Llama, Flux Klein e Groq OSS), links da fonte e data da consulta; Groq mostra limites publicados do Free Plan em separado. O texto distingue tarifa pública, valor cadastrado, cota/saldo/crédito da conta e deixa claro que o plano real não foi verificado. Pollinations permanece “não declarado” em vez de inventar valor.
- Verificação real: Docker `studio-next` reconstruído com Next production build + checagem TypeScript; página `/integracoes` e proxy `/api/ai/routes` retornaram HTTP 200 e renderizaram as 7 rotas reais. Playwright na página live confirmou 5 blocos de preço público (rotas de modelos conhecidos), o limite Free Plan, cota/crédito da conta como desconhecidos e sem overflow em viewport de 390 px (`document.scrollWidth=390`). Sem chamadas de geração.
- O catálogo do AI Gateway não foi escrito: seu campo `pricing.amount` escalar não representa tarifa de entrada+saída ou cobrança por tile; manter `unknown` no campo impede cotação incorreta. Fonte/limites públicos ficam no painel e documentação, separados de valores declarados por operador.
- `python3 tools/check_docs.py` e `git diff --check` passaram; Next build de produção passou. `npm run typecheck` fora do container não pôde executar porque dependências locais (`tsc`) não estão instaladas; o build Docker inclui a checagem de tipos.
- **Permanece in-progress:** custo/saldo/limite efetivo da conta e crédito promocional continuam desconhecidos; nenhum artefato novo e custo real foram produzidos por uma operação externa. Guard de custo desconhecido continua obrigatório.


## Operação real adicional — 2026-10-02 03:55 -03:00

- O teste real usou a rota Cloudflare brain1 após consentimento por operação e cap declarado de US$ 0,05. Provider retornou JSON, mas o gate editorial rejeitou a saída por literalidade; nenhum artefato/sinopse foi salvo.
- Tentativa registrada no banco: provedor/modelo/status conhecidos; `input_units`, `output_units` e `estimated_cost` vieram `NULL`. A resposta Cloudflare não expôs usage reconhecível; não inferimos custo. `scripts/14` e `scripts/15` antigos seguem drafts com gate falso/aprovação humana nula; não contam como qualidade aprovada.
- Código agora preserva usage opcional top-level/`result.usage` se um provider o retornar. A execução live após deploy continuou sem usage; metadados de custo da conta e preço efetivo permanecem desconhecidos.


## Review de aceite — 2026-10-02 04:00 -03:00

- Critérios 1–2: organização por modalidade, preços públicos oficiais conhecidos e fontes no painel/inventário; cota/saldo/crédito efetivos separados como unknown; guard de custo variável e consentimento por operação estão ativos e foram exercidos conscientemente neste teste.
- Critério 3 parcial: chamada real registrou rota/modelo/status, mas Cloudflare não devolveu usage/custo reconhecível e a resposta não criou artefato editorial porque o guard de originalidade rejeitou. Artefatos antigos 14/15 seguem reprovados, não qualificam qualidade editorial.
- Resultado do review: não aprovado para `done`; continua faltando evidência de custo/limite efetivos e artefato de provider em fluxo completo. Status retorna `in-review → blocked`; não declarar custo zero nem sucesso editorial.
