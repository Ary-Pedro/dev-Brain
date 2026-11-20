---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[p1-—-provar-pipeline-real-de-documento-para-conhecimento-aud|P1 — Provar pipeline real de documento para conhecimento auditável]]"
id: cl-real-knowledge-batch-20260929
title: Materializar lote real autorizado com evidências
type: subtask
status: blocked
priority: high
start: 2026-09-30
due: ""
progress: 75
assignees:
  - "[[pedro cezar]]"
tags:
  - knowledge
  - dados
  - extracao
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[03a-reconciliar-extractor-worker-e-documentacao|Reconciliar estado de extractor, worker e documentação]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T03:05:00-03:00
---

# Materializar lote real autorizado com evidências

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[03-materializacao-de-conhecimento-auditavel|P1 — Provar pipeline real de documento para conhecimento auditável]]

## Resultado esperado

Selecionar um pequeno lote de documentos autorizados já salvos; percorrer outbox, extração e query; revisar fatos efetivamente persistidos e rejeitados.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite
- [ ] Contrato único de extração cobre entity candidates, claims, observations, events, assessments e evidências; valida schema, limites, literalidade e localizador antes da persistência.
- [ ] Execução registra extractor/version/input/status/rejeição; reprocessamento por revision + extractor version é idempotente.
- [ ] Contrato único de extração cobre entity candidates, claims, observations, events, assessments e evidências; valida schema, limites, literalidade e localizador antes da persistência.
- [ ] Execução registra extractor/version/input/status/rejeição; reprocessamento por revision + extractor version é idempotente.

- [ ] Produz entidades/claims/observations/evidências reais que query retorna com `as_of`, fonte/revisão e gap.
- [ ] Trecho de evidência é literal/validado e não sustenta afirmação além do texto.
- [ ] Não há documentos gerados artificialmente, seed nem conteúdo coletado fora do fluxo Collector.

## Impedimento — 2026-09-30
Sem produtor real de candidatos: runtime usa só `RuleExtractor` (regex única) e `LLMExtractor` não tem client ligado (ver [[03a-reconciliar-extractor-worker-e-documentacao]]). Materializar lote real exige **decisão do proprietário**: (a) autorizar provedor/modelo/cota para LLMExtractor num lote pequeno, ou (b) ampliar regras determinísticas (cobertura baixa). Nenhum seed/mock será usado como substituto. Desbloqueia 01b, 03c, 04a, 10b.

## Decisão e progresso — 2026-10-01
- **Decisão do proprietário:** LLM é o produtor principal, `RuleExtractor` é fallback. Autorização de custo/egress dada em lote pequeno; provedor candidato Groq (`openai/gpt-oss-120b`, fallbacks no `.env` do MegaBrain).
- **Entregue (sem custo, só client falso):** `process_revision` em `collector/knowledge_extraction.py` — LLM opt-in (`COLLECTOR_LLM_ENABLED=1`), teto duro `COLLECTOR_LLM_MAX_RUNS` (ausente/0 = nenhuma chamada), 429 pausa o caminho LLM por 5 min, prompt v2 cobre claim/observation/event/assessment, truncamento `COLLECTOR_LLM_MAX_CHARS`; cada tentativa é run própria (falha do LLM fica auditável). Worker passa a chamar `process_revision`. 6 testes novos; extração 18/18; suíte 445 passed (2 falhas `test_repository` pré-existentes no worktree). Commit `c311685` na branch `agent/backlog-loop`.
- **Aguardando confirmação para a execução real:** modelo (120b vs 20b), passar `GROQ_API_KEY` ao container do Collector só para o lote, teto de documentos (proposto 20) e amostra diversa por categoria. Sem isso, a tarefa continua `blocked`; nenhum texto foi enviado a serviço externo.
- Nota de contrato: candidato sem `subject_identity_key` vira `unresolved_entity` e vai para a fila de revisão humana (03c), não vira claim — esperado e por desenho.

## Registro de provedores e lote — 2026-10-01
- **Entregue:** `collector/llm_providers.py` (presets groq/openrouter/openai/custom, protocolos plugáveis, cadeia ordenada `COLLECTOR_LLM_PROVIDERS`, variáveis reaproveitadas do MegaBrain: `GROQ_API_KEY`/`GROQ_MODEL`), `process_revision` com fallback entre provedores e depois regras, `scripts/extract_knowledge_batch.py` (dry-run por padrão), passthrough opcional no `compose.yaml`. Commits `c311685` e seguinte na `agent/backlog-loop`.
- **Bug achado só no Postgres real:** `LIKE 'llm%'` literal quebra o adaptador (`?`→`%s`); corrigido com parâmetro. Testes SQLite não pegavam.
- **Dry-run no Postgres real (sem chamada externa):** 20 revisões candidatas de 16 hosts distintos, ordenadas round-robin por host.
- **BLOQUEIO:** a execução `--run` (texto armazenado → Groq, chave `GROQ_API_KEY` do `.env` do MegaBrain num container descartável) foi negada pelo classificador de permissões do Claude Code. Não contornado. Para destravar: o proprietário roda o comando abaixo ou adiciona regra de permissão. Tarefa permanece `blocked`.
```
cd ~/devSpace/projeto/.worktrees/megabrain-collector
{ docker inspect source-collector-source-collector-1 --format '{{range .Config.Env}}{{println .}}{{end}}' | grep -E '^(COLLECTOR_DATABASE_URL|COLLECTOR_REQUIRED_BACKEND|COLLECTOR_CREDENTIALS_KEY)='; grep -E '^(GROQ_API_KEY|GROQ_MODEL)=' ~/devSpace/projeto/megabrain/.env; echo COLLECTOR_LLM_ENABLED=1; echo COLLECTOR_LLM_MAX_RUNS=20; echo COLLECTOR_LLM_PROVIDERS=groq; } | docker run --rm -i --network source-collector_default --env-file /dev/stdin --read-only --cap-drop ALL -v "$PWD/scripts/extract_knowledge_batch.py:/app/extract_knowledge_batch.py:ro" source-collector:wt python /app/extract_knowledge_batch.py --limit 20 --run
```

## Execução real liberada — 2026-10-01 17:10 -03:00

- Com permissão operacional atual, executado lote real de 3 revisões já salvas (`ririro.com`, `contosparadormir.com`, `pt.wikipedia.org`) em contêiner descartável, rede Collector, `--read-only`, sem seed/mock, `GROQ_MODEL=openai/gpt-oss-120b`, `COLLECTOR_LLM_MAX_RUNS=3`, egress `public_reference` e backup prévio. Nenhuma credencial/texto-fonte exposta em log ou Vault. Dry-run anterior retornou exatamente os mesmos três hosts.
- Três runs `llm:groq` persistidos como `failed`: 2 `JSONDecodeError` por resposta fora do JSON exigido, 1 `LLMRateLimited` (429). Fallback local `rule` retornou `skipped` nos três; entidade/claim/evidência factual seguem zero. Isso prova caminho de chamada, auditoria e teto, **não** materialização bem-sucedida. Não aumentar cota/repetir cegamente.
- Bloqueio agora é técnico/provider, não permissão. Investigar contrato JSON/finish reason do Groq sem vazar payload; qualificar outra rota explícita; escolher documentos com identificadores estáveis, pois `_valid_candidate` rejeita candidatos sem `subject_identity_key`. Seguir a próxima tarefa.

## Correção de contrato após falha — 2026-10-01 17:14 -03:00

- Diagnóstico: Groq retornou conteúdo não parseável como array em 2/3 chamadas. Documentação oficial Groq de Structured Outputs consultada; JSON object mode é opção suportada. Prompt v3 agora exige objeto `{"candidates":[...]}`, parser aceita envelope e array legado; cliente Groq solicita `response_format=json_object`, sem impor isso a outros providers. Commit `e8faa60`; 32 testes focados, suíte completa 484 passed/27 skipped, Ruff e build Docker passaram.
- Ainda **sem nova prova live** da correção: último run recebeu 429 e a conta/cota precisa esfriar. Não marcar tarefa concluída; próximo lote pequeno só depois de cooldown/quota e auditoria de evidência/identidade.

## Validação live do contrato v3 — 2026-10-01 17:17 -03:00

- Uma execução adicional autorizada, com teto global aumentado apenas de 3 para 4, reprocessou revisão pública já salva da Wikipédia sobre o Pastor Mentiroso. `llm:groq` v3 **completed** com JSON parseado, 8 candidatos e 8 rejeições `unresolved_entity`; `persisted=0`. Portanto correção JSON funciona no provedor real, mas contrato de identidade impede afirmar conhecimento sem revisão.
- Oito propostas auditáveis foram criadas: 3 vezes “O Pastor Mentiroso e o Lobo” (`work`), 2 “Esta página” (`webpage`) e 3 genéricas isoladas (`artwork`, `content`, `source`). Nenhum merge automático ou claim. Conteúdo não serve como prova factual conhecida; não promover.
- Inspeção da fila de fontes: documentos BBC recentes no journal têm só 81–279 caracteres (snippets RSS), embora títulos pareçam artigos completos; não usar essa fila para provar extração de texto integral. Materiais de pesquisa separados podem ter artigo completo, mas não entram automaticamente no outbox de conhecimento. Próximo passo: rota de revisão/replay de candidatos com identidade estável (03c) e lote de documentos de conteúdo completo, não snippets.

## Extração HTML real e gate de identidade — 2026-10-01 22:14 -03:00

- `88e1184`: parser HTML agora seleciona contêiner de corpo de artigo (`article`/JSON-LD/contêiner de conteúdo) antes de `<main>` amplo. Busca **real** via `POST /v2/research/search` retornou 201 e salvou 3 materiais de 3 domínios. Página pública da fábula caiu de 4.476 caracteres de revisão antiga com navegação/rodapé para 2.054 caracteres de corpo; texto novo ficou em `research_materials`, não foi falsamente anunciado como claim no journal.
- `cc79dbd`: candidato sem identidade só vira proposta após quote literal na revisão; proposta e rejeição usam mesma transação, evitando lock SQLite e proposta órfã. Suíte Collector: 488 passed/27 skipped; Docker atualizado; `/health/ready` 200.
- **Continua bloqueada** a materialização: 8 propostas antigas carecem de revisão individual; não há decisão/replay auditável por rejeição. Não aprovar metadados de página como fatos narrativos. Dados de pesquisa e outbox de conhecimento ainda não compartilham ponte automática.
- Entrega Git: commits locais em `agent/backlog-loop`; `git push` foi rejeitado pela política de execução (`approval required by policy`, `AskForApproval=Never`). Não pedir nova permissão nem alegar push remoto.


## Retomada — 2026-10-01 22:58 -03:00

- Sem execução nova de LLM e sem promoção artificial. As oito rejeições reais de 01/10 eram metadados/ambiguidade editorial da Wikipédia; foram encerradas como `rejected`, sem claim.
- A rota administrativa agora permite triagem e replay humano apenas de claim elegível, mas não há fonte narrativa factual em `pending` para provar aceitação/replay real ponta a ponta.
- 03b permanece `blocked` até lote real com claims/evidências de qualidade, escolhido entre documentos locais completos e sem aumentar cota às cegas.


## Reabertura com fonte elegível e cota limitada — 2026-10-02 00:10 -03:00

- Cloudflare foi explicitamente autorizado antes pelo proprietário. O Collector ainda não tem preset Cloudflare, mas seu adapter `custom` aceita o endpoint oficial OpenAI-compatible; não é necessário expor chave nem escrever segredo em arquivo.
- Dry-run real sobre Postgres: 20 revisões de 20 hosts. Fonte selecionada para primeira tentativa: documento já salvo `doc:02b7a128920ee0703b5e39e30134f33a8be683516084ee3d38a12779bf081895`, revisão `rev:703d6e0e4ee4b345f38cc2874230845f5d117d4810742aac94b6de69132ed18e`, página educacional oficial da SME Goiânia sobre efeito estufa, classe de privacidade `public_reference`, 5.815 caracteres, flag histórica `text_truncated=null` (completude não comprovada). Corpo possui cabeçalho/navegação e fontes citadas (ONU/WWF); não serve como notícia atual, mas é material educacional de ciência.
- Backup imediatamente anterior: `pre-batch.dump`, 18.186.156 bytes, SHA-256 `e605df3aae1b4d38ca555640d66793728f1a914f3127c06e1ac0ee8a79a56868`; `pg_restore --list` encontrou 199 itens. Uso do modelo limitado a **uma revisão**, modelo Cloudflare `@cf/meta/llama-3.3-70b-instruct-fp8-fast`; contador atual de tentativas LLM é 4, cap temporário será 5. Interromper após uma resposta; nada de retry/fallback pago.
- Status retomado `blocked → todo → in-progress`. Fonte e limite definidos antes de qualquer envio.
Execução real iniciada 2026-10-02 00:10 -03:00.

## Execução real e consulta ponta a ponta — 2026-10-02 00:29 -03:00

- Após duas chamadas autorizadas do Cloudflare (lote real, sem seed/mock), a fila de revisão continha cinco propostas da página pública da Prefeitura de São Paulo sobre IoT, além das seis propostas anteriores da referência educacional pública sobre efeito estufa. Datas de publicação das páginas não estavam identificadas; limite registrado, sem apresentá-las como notícias recentes.
- Revisão humana pela API Collector: duas afirmações literais sobre definição/escopo conceitual de IoT foram aceitas; ambas usam a mesma entidade explícita `Internet das Coisas (IoT)`. Três candidatos foram rejeitados com justificativas auditáveis: previsão futura, afirmação de produto potencialmente desatualizada e citação que não corresponde literalmente ao texto salvo.
- Consulta live `POST /v2/knowledge/query` para `Internet das Coisas (IoT)`: HTTP 200, `as_of` preenchido, dois registros suportados e duas citações apontando ao mesmo `document_id`/`revision_id` persistidos. Consultas pelos objetos isoladamente retornaram lacuna; nenhuma resposta foi inventada.
- Resultado: primeira prova end-to-end real concluída (fonte salva → extração LLM autorizada → revisão humana → claim/evidência → consulta/citações). Backups pré-lote registrados acima; nenhuma alteração direta de banco para revisão.
- A tarefa permanece `in-progress`: critérios amplos ainda pedem suporte/validação para demais tipos de conhecimento, idempotência/versionamento completo e amostra de qualidade/diversidade maior. Duas páginas não representam o acervo; nem a completude nem atualidade desses textos foi comprovada.


## Schema hardening e revisão — 2026-10-02 02:42 -03:00

- Encontrei uma lacuna concreta na validação da saída do extrator: campos desconhecidos eram aceitos, `negation` podia chegar como string e tipo/tamanho de quote/localizador/contexto não tinham limites. Implementei allowlist por tipo, validação de tipos JSON, limites de payload/campo/quote/localizador e teto de 50 candidatos por revisão. Candidato malformado agora falha com código auditável em vez de virar claim ambígua ou explodir num write downstream.
- Testes focados de extração: **37 passed**; suíte completa: **492 passed, 28 skipped**, aviso já conhecido de `StarletteDeprecationWarning`; Ruff F nos arquivos modificados e `git diff --check` limpos. Build/recreate real do Collector; `/health/ready=ready`, container healthy. Commits locais `a9c0e6d` (recovery anterior) e `315d0b5` (schema).
- Auditoria de dados atuais: 6 runs LLM persistidos, não aumentei cota nem reenviei fonte. A API live não tem `COLLECTOR_LLM_ENABLED=1`; DB real continua sem Observation/Event/Assessment (0) e sem claim com duas revisões. Não usar seed/mock para cumprir critério factual.
- Gate: **não aprovada para done**. Restam prova real de materialização para tipos temporais/assessment, consulta com fonte/revisão e idempotência/versionamento em dados reais. Status de revisão retorna a `blocked` até lote autorizado com fonte que sustente esses tipos e runtime configurado; dependência deve avançar via 03c/revisão de claims existentes sem chamadas externas adicionais.


## Gate após auditoria — 2026-10-02 03:05 -03:00

- A parte de contrato técnico avançou; a suíte final do momento ainda será repetida após endpoints/admin. Bloqueio não é teste: API de runtime está com LLM desabilitado e as 6 tentativas previamente registradas não justificam outra chamada sem revisar a fonte/cota. Há 2 claims reais citados via IoT, mas Observation/Event/Assessment permanecem 0 no banco atual; sem fonte que sustente esses tipos não vou fabricar conteúdo nem promover fatos.
- Retomar com material salvo completo, elegível, que literalmente sustente medidas/eventos/avaliações, e um teto de chamada/provider previamente configurado. Dependência impede concluir o lote 03b e segue bloqueada; outra tarefa do backlog continua em paralelo.


## Estado após validação atual — 2026-10-02 03:17 -03:00

- Contrato de saída agora falha fechado para campo extra, tipo errado, evidência/localizador/contexto acima do limite e acima de 50 candidatos. Build implantado no Collector real; suíte 495 pass/30 skip e 30/30 PostgreSQL16.
- Execução factual continua sem Observation/Event/Assessment; LLM está desativado no runtime e o histórico registra seis execuções LLM. Não disparei novas chamadas, não há prova para gerar esses tipos sem selecionar material salvo apropriado e configurar quota.
- Status permanece `blocked`; falta o lote factual vivo requerido, não código de teste.
