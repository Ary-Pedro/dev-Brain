---
type: session
scope: project
brain_policy: dev-brain
write_policy: dev-brain-only
audience: human
source: ai
status: active
date: 2026-11-07
tags: [daily, session, regua-viva, usquare]
---

# 2026-11-07 — Régua Viva

## Objetivo e autoridade

Entregar e revisar a aplicação local Régua Viva conforme `PLANEJAMENTO-REGUA-VIVA.md`, `ESPECIFICACAO-TECNICA-REGUA-VIVA.md` e instruções do usuário. A implementação foi autorizada expressamente. U-SQUARE é o método; Régua Viva é a aplicação/pipeline que organiza seu uso. Nenhuma eficácia é afirmada sem avaliação documentada.

Fontes consultadas: `PRODUCT.md`, planejamento, especificação, `INSTRUCOES-DE-IMPLEMENTACAO.md`, políticas e notas pertinentes do Dev-Brain, além da cópia nativa do documento metodológico v2. A nota histórica `00-tese-e-escopo.md` diverge e não substitui o escopo atual. Dez perguntas de Camada 1 foram confirmadas em `pesquisa-fundamentacao-teorica.md`.

## Decisões registradas

- Aplicação local, Python padrão e HTML/CSS/JS; dados só persistem ao baixar JSON. Importação valida tudo antes de substituir a sessão.
- O esquema externo segue `schema_version`, `evaluation`, `sources`, `answers`, `requirements`, `verifications`, `conflicts`, `measurements`, `method_adjustments` e `events`.
- Conferência direta da cópia nativa do v2: tabela principal de conflitos tem 12 campos; tabela de ficha de requisito cobre origem, pilares, fase/material, técnica/condições, resultado, conclusão, limites, pendência/responsável e ligação à matriz; quadro de conclusões distingue cinco situações; catálogo de Camada 2 inclui STRIDE, ISO/IEC 25010 e Nielsen. Isso informa a interface, não valida o método.
- UI não menciona PDFs ou quadros como instrução ao usuário; quando pertinente, aponta fontes originais públicas das técnicas.
- Groq permanece desligado sem fluxo seguro e consentimento de envio por chamada; R2 continua pendente de finalidade, retenção, acesso e exclusão. Credenciais expostas anteriormente não serão reutilizadas.
- `.gitignore` permanece `*` com exceção dele próprio; não há repositório Git. Docker limitou a memória nos projetos-alvo; o servidor local de processo único rodou diretamente no host.
- A direção visual code-led foi seguida de forma reversível; detector final marcou zero antipadrões e um advisory de heading, que persiste após `text-wrap: balance`.

## TODO de controle

### Fontes, implementação e produto
- [x] Consultar instruções/Dev-Brain, fontes metodológicas e documentos do projeto; registrar divergências.
- [x] Implementar interface local, esquema rastreável, servidor loopback, ajuda contextual, importação/exportação e relatório.
- [x] Fazer revisão independente e corrigir allowlist de respostas, IDs de requisitos, confirmação após validar import e campos faltantes no relatório.
- [x] Concluir jornada Edge: 390px e 1440px, sem overflow estreito inclusive apÃ³s a saÃ­da do verificador, salvar/reabrir, rejeiÃ§Ã£o sem perda, relatÃ³rio HTML escapado e API 200; resultado do verificador não empurra a navegação em telas pequenas.
- [x] Atualizar detector Impeccable: 0 antipadrões e 1 advisory; aplicar `text-wrap: balance` ao heading.
- [x] Rodar Graphify: nenhum código visível porque o `.gitignore` ignora tudo salvo a si mesmo.
- [x] Preservar `.gitignore` blanket; não criar Git nem incluir artefatos alheios.
- [x] Verificar navegação por Tab, foco visível e acionamento Enter no Edge; axe-core sem violações nos estados Contexto, Ferramentas e Ajuda.
- [ ] Inspeção com leitor de tela continua pendente.
- [ ] Testar saída parcial/erro induzido do verificador.
- [ ] Decisão de retenção/acesso/exclusão do R2; Groq fica desligado sem envio seguro e consentimento explícito.

### Testes e projetos de referência
- [x] Testes framework atualizados: Python 21/21 e JavaScript 12/12; `node --check` passou; verificador executado pela interface.
- [x] Adams42-front: Docker limitado a 768 MiB, `npm ci --ignore-scripts` e build passaram; lint falhou em três imports não usados; 15 vulnerabilidades reportadas, sem correção automática.
- [x] megabrain-collector: Docker limitado a 1536 MiB, 416 passaram, 26 skips, 1 falha temporal (fixture de 47 dias contra TTL de 30); PostgreSQL ignorado sem banco dedicado.
- [x] Loja estática inspecionada, sem manifest de testes/build; financeiro revisado sem executar migrações/seed; a-naty (~475 MB) não clonado.
- [x] Registrar escopo e resultados sem tratar testes dos alvos como validação de eficácia.
## Evidências finais

- Framework: `python -m unittest tests.test_app -v` — 21/21; `node --test tests/app.test.mjs` — 12/12; `node --check web/app.js` passou.
- Jornada navegador Edge isolado: 8 áreas de navegação, ajuda com 23 perguntas e quatro links originais, viewport 390px sem overflow; fixture de reserva com 33 respostas e um registro de cada tipo; API de validação HTTP 200. JSON reimportado; arquivo com campo extra foi recusado sem substituir a sessão. Relatório manteve os dados de conflito, fonte e eventos, e escapou `<script>`.
- Detector Impeccable servido localmente: zero antipadrões e uma recomendação advisory para heading quebrado; aplicada `text-wrap: balance`, advisory do heading de ajuda continua mesmo com `text-wrap: balance`; preservado o texto informativo. Capturas finais após ajuste: `D:\Temp\regua-viva-mobile.png` e `D:\Temp\regua-viva-desktop.png`.
- Adams42-front em Docker Node 24, teto 768 MiB: build passou; lint encontrou três imports não usados; dependências relataram 15 vulnerabilidades. Nenhuma atualização automática foi aplicada.
- megabrain-collector em Docker Python 3.12, teto 1536 MiB: 416 aprovados, 26 ignorados (PostgreSQL sem DB dedicado), 1 falha porque a fixture de 2026-09-21 excedeu 30 dias no relógio 2026-11-07. O repositório não foi alterado.
- Loja estática: leitura e comparação visual apenas; sem script de teste/build. Financeiro: manifests e scripts perigosos lidos, migrações não executadas. `a-naty` (~475 MB) não clonado. Esses resultados não são evidência de eficácia de U-SQUARE nem da Régua Viva.
- `graphify update .`: nenhum arquivo de código foi indexado porque o `.gitignore` raiz ignora tudo exceto ele próprio. Não há repositório Git.
- Edge headless isolado e servidor local continuam disponíveis para inspeção em `http://127.0.0.1:8765`. Não se utilizou Chrome compartilhado/extensão.

## Continuação — pacote, ferramentas e matriz multiplataforma

- Revisão independente encontrou e ajudou a corrigir validação JavaScript ausente para origem/data, edição de recomendação que mutava antes de validar e colisão potencial com pacotes Python `web`/`tests`. O teste de importação agora rejeita esses tipos; edição candidata só substitui o registro depois de validar. A instalação usa `share/regua-viva` e `sysconfig`, selecionando assets da árvore fonte somente se `pyproject.toml` existir.
- Matriz atual: Windows 10 Home 22H2, Python 3.13.17 e Node 24.22.2; WSL2 Ubuntu 26.04.1, Python 3.14.4; Node 24.22.2 Linux baixado da distribuição oficial e SHA-256 conferido; container Python 3.12-slim e Node 24-alpine. O wheel é puro Python (`py3-none-any`). O wheel instalado passou 21/21 testes no Windows e no Docker Linux Python 3.12 (768 MiB, 2 CPUs); no host Windows, entry point, HTTP health, arquivo estático e endpoint de checks passaram. Node passou 12/12 no Windows, WSL Linux e Docker Linux (768 MiB, workspace read-only). macOS não tem host/runner e permanece não verificado.
- `python -m build` produziu wheel e sdist; `twine check` aprovou ambos. `scripts/publish-pypi.ps1` reconstrói apenas os arquivos de release em staging novo e foi exercitado em modo sem publicação. A distribuição entregue em `dist/` contém os mesmos nomes/versionamento e foi validada por Twine.
- Jornada Edge foi refeita para a tela Ferramentas em 390px e 1440px; 7 receitas visíveis, importação de JSON redigido, preservação após importação inválida, relatório HTML com escape de `<script>`, formulário de saída associado ao alerta e foco no seletor inválido. Tab moveu o foco e manteve outline visível; Enter abriu “Método e ajuda”. A edição inválida de uma tensão foi recusada sem criar histórico.
- axe-core local, injetado no Edge headless, registrou zero violações em Contexto, Ferramentas e Método e ajuda. Em cada tela há uma verificação de contraste marcada como `incomplete` para o `span[aria-hidden="true"]`; requer avaliação visual/manual, não foi contado como aprovação de contraste. Leitor de tela não foi ensaiado.
- Bandit 1.9.4 foi executado pela receita em uma cópia temporária somente com `app.py`, testes e web. Resultado: 7 achados (2 baixos, 5 médios), nenhum alto; revisados como avisos sobre subprocesso fixo e chamadas HTTP/bind loopback nos testes, sem correção automática. Métricas e linhas foram importadas como saída sanitizada pela UI.
- Gitleaks 8.30.1 rodou num container limitado (768 MiB) contra uma fixture sintética com valor fictício. `--redact --report-path=-` redigiu o valor no JSON de stdout; o código de saída 1 indicou a detecção esperada. O JSON redigido foi anexado pela UI e não contém a chave fictícia original. Não foi feito scan integral da pasta, que contém fontes e documentos de referência.
- `graphify update .` não encontrou código elegível: o `.gitignore` blanket deixa somente o próprio `.gitignore` visível ao índice. Não há Git na pasta.
- Portão externo ainda pendente: nenhuma variável `TWINE_*`, `.pypirc` ou token no keyring. Não há remote Git/identidade OIDC para Trusted Publishing. O nome `regua-viva` retornou 404 na consulta inicial, que não reserva namespace. Publicação real não foi executada. Também não foi escolhida uma licença de redistribuição; o metadado de licença permanece ausente para não conceder direitos sem decisão do titular.

## Pendências e limites

- Sem armazenamento R2 nem integração Groq; falta definir finalidade, acesso, retenção e exclusão antes de transmissão externa.
- Não foi feito ensaio manual de leitor de tela/teclado com usuário nem provocada saída parcial do verificador.
- Os projetos-alvo foram somente amostras de teste/simulação com escopo listado acima; não são avaliação de eficácia ou qualidade global.
- A direção visual code-led foi seguida de forma reversível; detector final marcou zero antipadrões e um advisory de heading, persistente após `text-wrap: balance`.
