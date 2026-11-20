---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[03-roteiro-completo-e-qualidade-editorial|P1 — Garantir roteiro completo, campo a campo, com aprovação humana]]"
id: mb-approved-real-script-20260929
title: Concluir uma história real até roteiro aprovado
type: subtask
status: blocked
priority: high
start: ""
due: ""
progress: 65
assignees:
  - "[[pedro cezar]]"
tags:
  - roteiro
  - qualidade
  - workflow
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[02c-fechar-pesquisa-de-lacuna-e-reescrita|Fechar ciclo de lacuna, candidatos e reescrita]]"
  - "[[03b-gate-de-qualidade-e-revisao-humana|Aprimorar gate literário e revisão humana]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T03:55:00-03:00
---

# Concluir uma história real até roteiro aprovado

Project: [[MegaBrain|MegaBrain]]
Parent: [[03-roteiro-completo-e-qualidade-editorial|P1 — Garantir roteiro completo, campo a campo, com aprovação humana]]

## Resultado esperado

Após corrigir disponibilidade/configuração do provider e integrar Collector, percorrer fluxo real com material salvo ou autoria manual explicitamente escolhida. Avaliar roteiro final sem exigir que usuário leia blocos internos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Existe história real, completa e aprovada pela pessoa; cenário/estilo/categoria são coerentes.
- [ ] Evidência distingue Collector utilizado, fontes selecionadas, resposta de IA, gravação, revisão e aprovação humana.
- [ ] Sem fallback/mock, sem usar texto de fonte como conteúdo final e sem marcar aprovado quando provider rejeita.

## Execução real — 2026-09-30 21:39

- Grupo narrativo 2 reescrito (revisão 4, 4 referências selecionadas, zero janelas exatas de 10 palavras com fonte), associado ao projeto 34, universo 40, classificação 3 e materializado como ideia 263.
- Primeira tentativa de workflow retornou 503 porque Temporal estava desligado; orquestrador foi iniciado. Segunda tentativa criou workflow, mas roteirização falhou: apesar de `llm_route=text-cloudflare-brain2`, o worker chamou Groq e recebeu 429. Causa rastreada ao decoder Temporal: união de dataclasses tentava `PipelineActivityInput` antes de `PipelineActivityRoutedInput` e descartava silenciosamente o campo novo. Ordem corrigida e `llm_route` exigido; teste real de serialização confirma compatibilidade com payload antigo e int legado. Reexecução pendente.

## Rodadas de roteiro — 2026-09-30 21:48

- Nova execução usou exclusivamente Cloudflare (telemetria 463–467), mas o roteiro foi reprovado por CTA/hook faltando. Revisão e reparo genéricos omitiam esses campos obrigatórios; prompts corrigidos.
- Rodada seguinte (Cloudflare 468–472) ainda falhou: candidato final sem cenas. Adicionado esquema JSON explícito para `hook`, `beats`, `cta`, `caption`, `hashtags` nos prompts de rascunho/revisão/reparo e diagnóstico estrutural sem texto-fonte. Terceira execução em andamento. Nenhum script foi salvo ou aprovado indevidamente nas duas falhas.

## Gate real e correção — 2026-09-30 22:00

- Terceira rodada produziu script 13 com 6 cenas, Cloudflare declarado, mas quality gate reprovou `scene_spec_valido` e `problema_e_payoff`. Auditoria do registro real: seis `wardrobe` vazios; narração continha frases quebradas por uma expansão mecânica de palavras via `intention` (`e se sentir...`); ato final genérico. Não aprovado.
- Corrigido contrato pré-persistência para exigir figurino de personagem visível e problema/payoff quando o perfil exige; plano passa figurino concreto, se existir, para cena. Removida expansão mecânica de narração abaixo do mínimo: agora texto curto volta ao modelo ou reprova, sem inflar palavras com frases ruins. Prompts reforçados com meta de 100 palavras, perda concreta e escolha/resultados visíveis. 80 testes relevantes, Ruff e diff check passaram. Quarta rodada ainda não gerou script; quinta rodada em curso.

## Nova rodada / teto de custo — 2026-09-30 22:06

- Quinta execução falhou antes de persistir: 6 cenas e 102 palavras, mas gate lexical de problema/payoff não reconheceu verbos concretos comuns. Ampliados sinônimos de ataque/reparo com regressão.
- Auditoria revelou fanout oculto: rota manual possuía apenas uma execução Temporal, mas `script_gen.run` internamente fazia uma segunda cadeia completa de planner/drafter/reviewer e até duas rodadas de melhoria. Em rota explicitamente selecionada, agora só uma cadeia editorial com até dois reparos locais do contrato; nova tentativa exige ação explícita.
- Gate literal de 10 palavras contra textos do Collector incluído antes da persistência do roteiro. 82 testes relevantes e Ruff passaram. Sexta execução real iniciada; sem aprovação automática.

## Sexta rodada: gate técnico passou, revisão editorial reprovou — 2026-09-30 22:10 -03:00

- Workflow real `content-idea-263-narrative` concluiu; script 14 foi salvo com `quality_gate.passed=true` e 11 checks verdes. `approval_status=gated`: **não aprovado por humano**, sem mídia/MP4.
- Auditoria do payload real `GET /scripts/14`: cenas 1–4 mostram mentira, lobo e descrédito; cena 5 apenas reflexão; cena 6 apenas **decisão** de mudar/trabalhar, sem ato concreto nem confiança recuperada. O cliffhanger declara confiança recuperada, contradizendo a cena final. Hook/CTA genéricos. `scene_spec.universe=null`, `visible_characters=[]`, `character=null` nas seis cenas, apesar de João constar nos prompts visuais.
- Qualidade editorial e contrato de cena ainda não atendem ao critério de aceite; não promover/aprovar script 14. Falha detalhada em `03b-gate-de-qualidade-e-revisao-humana.md`; corrigir gate/prompt e repetir workflow real com rota e custo explícitos, depois reauditar o texto final.
- O worker desta rodada iniciou antes de carregar o gate pré-persistência de cópia literal do Collector. Os 11 checks verdes não comprovam essa proteção em runtime; próxima rodada deve ocorrer após reinício do worker e auditoria independente de sobreposição textual.

## Rodadas 7–11 e impedimento operacional — 2026-09-30 22:40 -03:00

- Rodada 7 criou script 15 via Cloudflare: universo `vila_das_colinas` chegou a outline, render_spec e seis cenas; conteúdo ainda vago (“desafio”, “tarefas”, “reconstruiu a confiança”) e personagem visual não vinculado. Gate pós-correção reprova. Não aprovado.
- Rodadas seguintes com rota explícita: Cloudflare brain2 devolveu 429; brain1 produziu respostas abaixo do contrato (37 palavras; depois 82 palavras sem payoff concreto); nova tentativa brain2 após cooldown foi bloqueada por checagem obsoleta `circuit_state=open` apesar de prazo vencido. API e worker foram corrigidos para aceitar probe somente após cooldown, sem fallback/retentativa automática. Próxima brain2 chegou ao provider e recebeu 429 real. Nenhuma dessas rodadas persistiu/validou roteiro novo.
- Correção adicional: perfil `per_episode` mantém personagem episódico mesmo com universo atribuído; prompt deixa de exigir `character=null` na narração com personagem visível, e normalização liga nome explicitamente presente no prompt visual ao frame. Frases vagas agora reprovaram no contrato antes da persistência.
- Impedimento: provedores atuais ainda retornam 429 ou JSON/editorial insuficiente. Não houve roteiro aprovado nem MP4. Prosseguir com recuperação de quota/configuração ou outro provedor explicitamente configurado; não fingir aprovação de script 14/15. Última suíte: 763 passed, 54 skipped, 1 warning.

## Nova execução real — 2026-10-01 16:51–17:00 -03:00

- API, Temporal worker e Studio da branch `agent/backlog-loop` ativos; migration `20260930_01_script_approval_provenance` aplicada após backup e verificada (52 migrations, sem drift). Scripts 13–15 seguem `drafted`, gate falso, `approved_by/approved_at` nulos.
- Rota explícita `text-cloudflare-brain2`, workflow `01a0f903-2c13-73e0-b8e3-e96becf67ee4`, terminou sem novo roteiro: 429 real do provider. Rota `text-cloudflare-brain1`, workflow `01a0f903-a5b7-79e6-a5b5-9c3c36a872d5`, retornou 6 cenas/86 palavras após revisão e reparos, mas sem problema concreto e payoff; gate recusou antes de gravar script. Nenhuma aprovação ou MP4. Ambas execuções foram `goal=narrative`, `auto_approve=false`, `prepare_distribution=false` e custo variável autorizado explicitamente para cada operação.
- Estado `blocked`: quotas/qualidade do provedor atual impedem roteiro aprovado. Próximo passo é provider textual JSON de qualidade configurado explicitamente e uma execução real revisada, não afrouxar gate nem aprovar texto fraco. Seguir outras tarefas.


## Retomada autorizada e correção do gate — 2026-10-02 03:48 -03:00

- Dependências `02c` e `03b` confirmadas `done`; retomei `blocked → todo → in-progress`. Um uso real autorizado da rota Cloudflare brain1, com limite declarado de US$ 0,05 e consentimento `allow_unknown_cost=true`, retornou JSON válido, mas o guard de cópia literal rejeitou a sinopse antes de salvar qualquer grupo. DB confirmou `story_groups` sem novo registro; sem fallback/retentativa implícita.
- Corrigi o prompt de agrupamento para tornar explícito o limiar do guard (nenhuma sequência literal de 10+ palavras), sem afrouxar proteção. Também corrigi a telemetria do adapter Cloudflare para preservar `usage` quando o provider o devolver; execução real observou usage/custo `NULL`, então nenhum valor foi inventado. Commit local MegaBrain `afb8c5f`; revisão unitária 3 testes relevantes passou, Ruff/compile/diff limpos. API reiniciada e readiness real OK.
- Próximo passo: uma única repetição explícita da mesma ação de agrupamento após correção; se falhar novamente, parar e investigar sem disparar novas chamadas.


## Revalidação real após correção — 2026-10-02 03:55 -03:00

- Uma repetição explícita, mesma rota `text-cloudflare-brain1`, `allow_unknown_cost=true`, limite US$ 0,05. Provider retornou sucesso técnico; API respondeu 409 porque a nova sinopse ainda contém sequência literal longa da fonte. Nenhum grupo foi gravado (contagem permaneceu 2). Não foi aprovado, não houve fallback nem outra repetição.
- Telemetria live: route 2, Cloudflare Llama 3.3 70B, `generate_json/success`; tokens e custo permaneceram `NULL` mesmo após preservar usage opcional do envelope. Cloudflare não forneceu usage consumível nesta resposta; preço efetivo não pode ser inferido.
- Prompt alinhado ao limiar de 10 palavras não foi suficiente. O texto gerado não fica persistido, então não é possível atribuir com segurança qual material causa a sobreposição; não enfraqueci gate nem alterei fonte.
- **Status bloqueado** por qualidade repetida de saída do provider Cloudflare nesta operação; sem roteiro/sinopse aprovada. Próximo passo: auditar estratégia de síntese/originalidade por bloco e capacidade de obter outra rota real antes de novo consentimento de geração. Não disparar chamada automática.
