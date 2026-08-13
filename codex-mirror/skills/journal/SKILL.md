---
name: journal
description: Resume a sessão atual no dev-Brain — cria/atualiza a daily note (problema→solução, decisões, keywords) e extrai LIÇÕES reutilizáveis em know/lessons/. Use ao FIM de uma sessão de trabalho, quando o usuário diz "journal", "fim de sessão", "/journal", "resuma o dia", "registra o que fizemos", ou quando quer transformar o que foi discutido em memória reaproveitável (o "dev treinado"). Usa o contexto vivo da conversa — não relê transcript.
---

# /journal — diário + lições do dev-Brain

Transforma a sessão atual em memória reutilizável. Você JÁ tem o contexto da conversa — use-o direto.

## Passos

1. **Determine a data.** Use a data de hoje (do contexto do sistema), formato `YYYY-MM-DD`.

2. **Daily note** → `~/devSpace/dev-Brain/daily/<YYYY-MM-DD>.md`.
   - Se já existe, **append** um bloco de sessão (não sobrescrever).
   - Frontmatter (só se arquivo novo): `tags: [daily]` + `date: <YYYY-MM-DD>`.
   - Bloco por sessão:
     ```
     ## Sessão <HH:MM> — <título curto>

     **Tópicos:** <1 linha>

     **Problema → Solução:**
     - **P:** <problema> → **S:** <solução aplicada> · arquivos: `path`
     - ...

     **Decisões:** <bullets de decisões de arquitetura/padrão>
     **Pendências:** <bullets>
     **Keywords:** #kw1 #kw2 #kw3
     **Lições:** [[lessons/<slug>]] (links pras lições extraídas)
     ```

3. **Promova observações do task-observer** (se o skill estiver ativo nesta sessão) → `~/.claude/projects/<project-id>/skill-observations/log.md` (irmão de `memory/` no mesmo project-id — ver `~/.claude/projects/*/memory/`).
   - Leia as observações marcadas **OPEN**.
   - As que generalizam (padrão reaproveitável, não correção pontual) viram lição no passo 4 — mesmo formato, mesma checagem de duplicidade.
   - As que não generalizam: deixe como estão no log (não é o journal que decide "não generalizou" — só promove o que já bate o critério do task-observer).
   - Após promover, marque a observação como resolvida no log (referenciando a lição/daily criada), pra não promover de novo na próxima sessão.
   - Log inexistente ou sem observações OPEN → pule este passo, sem erro.

4. **Extraia LIÇÕES reutilizáveis** → `~/devSpace/dev-Brain/know/lessons/<slug>.md` (uma por problema não-trivial com solução genérica, seja da conversa ou promovida do passo 3).
   - `slug` = kebab-case do problema (ex.: `pep668-pip-venv`, `port-conflito-docker`).
   - Se já existe lição do mesmo tema, **atualize** (adicione caso/refine) em vez de duplicar.
   - Formato:
     ```
     ---
     tags: [lesson, <stack-ou-tema>]
     keywords: [palavra1, palavra2, ...]
     aliases: [<slug>]
     ---

     # <problema curto>

     **Contexto:** <quando aparece>
     **Sintoma:** <erro/comportamento exato, citação literal se houver>
     **Causa:** <raiz>
     **Solução:** <passos / comando / padrão>
     **Evitar futuro:** <regra preventiva>
     **Visto em:** [[daily/<YYYY-MM-DD>]] · stack [[<know-da-stack>]]
     ```
   - Só crie lição se for **reaproveitável** (não pra tarefa trivial/única).

5. **Indexe** → garanta linha em `~/devSpace/dev-Brain/know/lessons/README.md` (tabela: lição | keywords). Append se faltar.

6. **Responda** ao usuário: caminho da daily + lições criadas/atualizadas (1 linha cada) + observações do task-observer promovidas (se houve).

## Princípios

- Keywords são o gancho de recall futuro — extraia do PROBLEMA (erro, tecnologia, sintoma), não da solução.
- Lição boa = outro dev (ou Claude noutra sessão) resolve o mesmo problema lendo só ela.
- Não invente: só registra o que aconteceu na sessão.
- Curto. Sinal, não diário pessoal.

Ver `dev-Brain/routing.md` · lições alimentam recall via `know/lessons/` + tags.
