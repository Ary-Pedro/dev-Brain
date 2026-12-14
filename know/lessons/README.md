---
token_policy: summary-first
type: moc
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: human
source: ai
status: active
tags: [know, lessons, moc]
aliases: [lessons]
---
# lessons — memória reutilizável (o "dev treinado")

> Problema → solução keyworded, extraído de sessões reais via `/journal`.
> Recall futuro: por tag, por keyword no frontmatter, ou busca semântica ([[hybrid-views]]).
> Antes de resolver um problema novo, **procure aqui** (e nas daily notes) por sintoma/keyword parecido.

## Como nasce

- `/journal` ao fim da sessão → daily note em `daily/` + 1 lição por problema reaproveitável aqui.
- Hook SessionEnd grava breadcrumb automático em `daily/<data>.md` (tópicos + arquivos); `/journal` enriquece.

## Convenção

`lessons/<slug>.md` · frontmatter `tags: [lesson, <tema>]` + `keywords: [...]`. Atualizar lição existente em vez de duplicar.

## Índice

| Lição | Keywords |
|-------|----------|
| [[montar-dev-brain-ai-operacional\|Como montar um dev-Brain AI-operacional]] | dev-brain, second-brain, ai-operational, vault, graphify, embeddings |
| [[claude-agents-load-on-boot\|Claude Code: agents/hooks novos não carregam na sessão atual]] | claude-code, agents, hooks, sessionstart, boot, registry |
| [[docker-port-already-allocated\|docker: Bind for 0.0.0.0:PORT failed: port is already allocated]] | docker, compose, porta, port-allocated, conflito |
| [[linuxserver-selkies-waiting-for-stream\|linuxserver/obsidian (Selkies) preso em "Waiting for stream"]] | selkies, webrtc, kasmvnc, obsidian, linuxserver, waiting-for-stream, stream |
| [[obsidian-basename-collision\|Obsidian: wikilink ambíguo por basename igual em pastas diferentes]] | obsidian, wikilink, basename, colisao, shortest-link, vault |
| [[pep668-pip-externally-managed\|pip falha: externally-managed-environment (PEP 668)]] | pip, pep668, externally-managed, venv, wsl, debian |
| [[apirequest-fetch-vs-axios\|Cliente API fetch-style ignora data/params (axios)]] | apiRequest, fetch, axios, data, params, body, query-string |
| [[campaign-message-queue-waba-template\|Campanha não entrega template a contato frio (fila ignora WABA template)]] | campanha, message-queue, fan_out, _send_via_adapter, waba-template, cold-contact |
| [[celery-result-backend-memory-url\|Celery: ModuleNotFoundError No module named 'memory']] | celery, result-backend, memory, broker, cache+memory, settings-test |
| [[django-unique-soft-delete-base-manager\|Campo unique reusado após soft-delete (base_manager)]] | django, unique, soft-delete, duplicate-entry, 1062, sequence, base_manager |
| [[django-uuid-pk-vs-integerfield\|UUID PK + serializer IntegerField + Number() = links zerados]] | django, uuid, drf, serializer, IntegerField, UUIDField, NaN |
| [[meta-cloud-api-accepted-not-delivered\|Meta Cloud API: aceita (wamid) mas não entrega]] | meta, whatsapp, cloud-api, wamid, payment, allowlist, 24h-window, template |
| [[meta-webhook-setup-gotchas\|Meta WABA webhook + Embedded Signup: gotchas]] | meta, webhook, callback-url, append-slash, subscribed_apps, override_callback_uri, per-waba, app-domains, config_id, js-sdk, vite-allowedhosts |
| [[craft-js-playwright-manual-builder-check\|Script manual (não-framework) pra validar o builder Craft.js passo a passo]] | playwright, craft.js, builder, manual-check, screenshot-walkthrough, landing-pages, form-validation |
| [[e2e-storagestate-limpa-i18next-locale\|Playwright: storageState origins:[] zera i18nextLng e UI renderiza em inglês]] | playwright, storageState, i18next, locale, placeholder, en-us, pt-br, timeout |
| [[django-migration-add-add-conflito-staging-main\|MR aponta pra staging mas divergência com main — achar o conflito real antes de resolver]] | migration, add-add, conflito, merge-base, staging, main, dependencies, dangling, merge-tree |
| [[dev-frontend-alpine-sem-chromium-playwright\|Rodar Playwright pelo container frontend (alpine) falha: chromium não existe em /usr/bin/chromium]] | playwright, chromium, executablePath, alpine, docker-compose, docker-compose.e2e.yml, ms-playwright |
| [[phone-normalize-duplicate-contacts\|Telefone sem código de país duplica contato/sessão]] | telefone, normalize, e164, wa_id, country-code, find_or_create, phonenumbers |
| [[waba-number-platform-type-cloud-api\|WABA: número não envia (ON_PREMISE / SMB)]] | waba, whatsapp, cloud-api, on-premise, platform_type, 133010, coexistence, register |


| [[route-antes-de-editar-componente\|Modal/tela errada: trace rota antes de editar componente]] | rota, componente errado, modal, URL, route, debugging, App.jsx |
| [[pre-prod-staging-nao-e-main\|"Pre-prod" no MailerWeb = staging com branch deployado, não main]] | pre-prod, staging, main, branch, referência, comparação |
| [[committed-vs-working-tree\|Distinguir estado commitado vs working tree antes de diagnosticar]] | git diff, working tree, HEAD, imports quebrados, undefined |
| [[llm-quantitative-constraint-prompting\|LLM ignora restrição quantitativa vaga em prompt]] | prompt, word-count, budget, dialogue, groq, faixa-vaga |
| [[remotion-docker-tsconfig-noreact\|Remotion em Docker: tsconfig.json + remotion/no-react]] | remotion, docker, tsconfig, no-react, zod, browser-ensure |
| [[docker-compose-new-package-volume-missing\|Docker Compose: ModuleNotFoundError por pacote novo sem volume]] | docker-compose, volumes, modulenotfounderror, bind-mount |
| [[clickhouse-docker-healthcheck-cluster-s3\|Langfuse self-host: trio de erros ClickHouse/S3]] | clickhouse, healthcheck, replicatedmergetree, cluster, langfuse, s3 |
| [[claude-bash-background-cwd-drift\|Claude Code: bash em background com CWD fantasma]] | cwd, background, bash, claude-code, wrong-directory |
| [[nextjs-standalone-docker-rebuild-required\|Next.js standalone em Docker: editar não muda o que roda]] | nextjs, standalone, docker, rebuild, stale-build |
| [[frontend-validator-vs-input-mask\|Máscara aceita formato que o validador rejeita (falso "inválido")]] | validador, mascara, input-mask, isValidPhone, +55, country-code, false-rejection, formulario |
| [[quota-guard-todos-entry-points\|Regra de limite/quota driblada por entry-point alternativo]] | quota, limite, bypass, entry-point, callback, embedded-signup, service-layer, guard |
| [[graphify-readonly-repo-scratch-pattern\|graphify sempre cria graphify-out/ no path escaneado — perigoso em repo read-only]] | graphify, read-only, repo empresa, graphify-out, scratch-dir, vendor-exclude, multi-repo, build-all |
| [[git-push-protection-secret-in-note\|Push bloqueado por secret vazado numa nota (GitHub push protection)]] | push-protection, GH013, secret-scanning, token-leak, hf_, dotenv, env-var, gitignore, git-amend, breadcrumb |
| [[django-update-fields-nao-sobrescreve-outras-colunas\|save(update_fields=...) não sobrescreve colunas fora da lista]] | update_fields, save, stale object, partial save, django orm |
| [[django-atomic-block-mutacao-pos-with-inalcancavel-em-excecao\|Código depois de with transaction.atomic() é inalcançável se o bloco lançou exceção]] | transaction.atomic, with block, exception propagation, rollback |
| [[git-squash-reorder-nao-interativo\|Redistribuir/reordenar/squashar commits sem editor interativo]] | git rebase interactive, squash, reorder commits, GIT_SEQUENCE_EDITOR, GIT_EDITOR |
| [[docker-compose-service-rename-quebra-script-hardcoded\|Serviço renomeado no docker-compose.yml quebra script com lista hardcoded]] | docker compose, service rename, smtp-proxy, exim, hardcoded service list |

| [[django-migration-numero-duplicado-branches-paralelas\|Duas migrations com mesmo número em branches paralelas quebram deploy]] | django migration, numero duplicado, conflito de migrations, deploy_preview, makemigrations --merge |
| [[fork-agent-ignora-instrucao-readonly\|Fork instruído "só audite" pode editar mesmo assim]] | fork, subagent, read-only, edita fora do escopo, nested agent, token burn |
| [[celery-redis-ssl-forcado-scheme-mismatch\|Celery quebra com redis:// quando settings força SSL incondicionalmente]] | rediss, ssl, celery, redis, ValueError, scheme-mismatch, production-settings-local |
| [[docs-titulo-instrucao-precisa-verbo-acao\|Título de seção "(Mandatory)"/"(Obrigatório)" sem verbo de ação não muda comportamento]] | mandatory, obrigatório, título de seção, instrução para IA, CLAUDE.md, AGENTS.md, graphify |
| [[gitlab-ci-curl-artifact-sem-job-token\|curl pra artifact de job em repo GitLab privado sem auth falha calado]] | gitlab, ci, curl, artifact, job-token, private-repo, 401, 403, silent-bug |
| [[playwright-craftjs-builder-autosave-mascarada-validacao\|Teste E2E "passa" com HTTP 200 mas clique real foi bloqueado — autosave mascara (Craft.js/Playwright)]] | playwright, craftjs, connectors.create, copilot-builder-sync, autosave, waitForResponse, pieceName, pageTitle, race-condition, mailerweb-builder |

Ver [[routing]] · [[_strategy]] · daily em `daily/`.

| [[documentation-canonical-entrypoint|Documentação distribuída precisa de uma entrada canônica]] | documentation, single-source-of-truth, readme, roadmap, historical-docs |
| [[validacao-gui-remota-canvas|Validar GUI remota renderizada como canvas]] | selkies, electron, canvas, command-palette, screenshot, estado-persistido, playwright |
| [[mcp-host-nativo-antes-de-bridge|Preferir MCP nativo do host antes de adicionar bridge]] | mcp, bridge, plugin-host, docker, localhost, bind, autenticação |
| [[teste-pipeline-fixture-vazia-falso-positivo|Teste de pipeline passa sem exercitar o caminho principal]] | pipeline, fixture-vazia, falso-positivo, unittest, side-effect, persistencia |
| [[e2e-opt-in-nao-e-cobertura-continua|Spec E2E opt-in não é cobertura contínua]] | playwright, e2e, opt-in, test-skip, ci, cobertura, release-readiness |
| [[prioridade-humana-admissao-por-recursos|Prioridade humana deve agir na admissão por recursos]] | human-first, fila, fifo, admission-control, ram, prioridade, automacao |
| [[roadmap-rastreabilidade-intencao-runtime-evidencia|Roadmap deve reconciliar intenção, runtime e evidência]] | roadmap, rastreabilidade, histórico-git, runtime, evidência, dod, snapshot |

| [[consolidacao-documental-sem-perder-runtime]] | markdown, runtime, working-tree, backup, checksum |

| [[docker-stats-teto-nao-e-consumo\|Docker Stats: teto não é consumo]] | docker-stats, memory-limit, cgroup, ram, admissao |

| [[outbox-ack-tardio-preservar-resultado]] | outbox, ack, corrida, erro-terminal, idempotencia, lease |

- [[criterio-aceite-nao-e-estrategia-implementacao]] — aceite, escopo, restrição gratuita, planejamento, evidências
| [[evidencia-antes-da-identidade-em-extracao-llm]] | llm, evidence, entity-resolution, quote, transaction, html-boilerplate |

| [[testes-temporais-fixture-expirada]] | time-dependent-test, ttl, fixture, fake-clock, freshness |
| [[python-wheel-assets-sysconfig]] | pyproject, wheel, package-data, data-files, sysconfig, setuptools, cross-platform |
| [[saida-estruturada-prefixo-progresso]] | scanner, stdout, json, exit-code, progresso, bandit, findings |
| [[tarefa-concluida-nao-descreve-integracao]] | erp, integracao, bling, omie, tarefa concluida, evidencia |

| [[next-lcp-conteudo-inicial-oculto|Conteúdo inicial oculto e LCP]] | LCP, animação, opacidade, hidratação |

| [[filtro-relevancia-termo-generico-boilerplate|Termos genéricos de descrição contaminam filtros de relevância]] | search, relevância, filtro de área, boilerplate, termo genérico, substring, vaga |
