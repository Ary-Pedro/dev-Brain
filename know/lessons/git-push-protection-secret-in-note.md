---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, git, security]
keywords: [push-protection, GH013, secret-scanning, token-leak, hf_, dotenv, env-var, gitignore, git-amend, breadcrumb, huggingface, github]
aliases: [git-push-protection-secret-in-note]
---
# Push bloqueado por secret vazado numa nota (GitHub push protection)

**Contexto:** commitar backlog de notas/markdown num repo GitHub e o push é rejeitado. Comum quando uma nota registra literalmente um prompt/log que continha um token colado (ex.: auto-breadcrumb do dev-Brain, transcript de sessão, `.md` de debug).

**Sintoma:** push recusado com
```
remote: error: GH013: Repository rule violations found for refs/heads/main.
remote: - GITHUB PUSH PROTECTION
remote:     - Push cannot contain secrets
remote:       —— Hugging Face User Access Token ——
remote:        locations:
remote:          - commit: <sha>
remote:            path: daily/2026-07-23.md:29
```
Aponta commit + arquivo + linha exatos. O push é **atômico**: NADA vai pro remote (nenhum commit do batch é aplicado).

**Causa:** um secret real (HF `hf_…`, OpenAI `sk-…`, GitHub `ghp_…`, AWS `AKIA…`, JWT `eyJ…`) entrou em texto versionado. Push protection do GitHub escaneia o diff e bloqueia antes de aceitar o ref.

**Solução (SEM usar a URL de "unblock" — ela publica o secret):**
1. Localizar: `grep -rnE 'hf_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}|ghp_[A-Za-z0-9]{36}|AKIA[0-9A-Z]{16}|eyJ[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}' <dirs>`
2. Mover o valor pra `.env` (gitignored) e referenciar por **nome de variável** na nota/código: `` `$HF_TOKEN` (ver `.env` local) ``. Versionar só `.env.example` (template sem valor) — precisa de exceção no gitignore se o padrão for `.env.*`:
   ```gitignore
   .env
   .env.*
   !.env.example
   ```
3. Purgar o secret do(s) commit(s) que ainda o contêm:
   - **commit local não publicado** (remote ainda no sha anterior — confira `git rev-parse origin/main` vs `HEAD`): `git commit --amend` basta, **sem force-push**. Não é reescrita de história pública.
   - **commit já publicado**: aí sim rebase/`filter-repo` + force-push coordenado.
4. Confirmar: `git show HEAD:<path> | grep -c '<prefixo-token>'` → `0`.
5. `git push` normal.
6. **Rotacionar o token de qualquer jeito** — bloqueado ou não, ele existiu em claro no working tree ⇒ comprometido.

**Evitar futuro:** nunca colar secret em prompt/nota — se precisar registrar, escreva o nome da variável. `.env` sempre gitignored + `.env.example` versionado. Antes de commitar backlog de `.md`/transcript/breadcrumb, rodar o grep de secrets. Auto-classifier de git pode barrar `--amend` achando que é história pública: confirmar `origin/main` != `HEAD` (commit local) prova que não é force-push.

**Visto em:** [[daily/2026-07-31]] · relacionado [[graphify-readonly-repo-scratch-pattern]]
