---
tags: [lesson, gitlab-ci, devops]
keywords: [gitlab, ci, curl, artifact, job-token, private-repo, 401, 403, silent-bug]
aliases: [gitlab-ci-curl-artifact-sem-job-token]
---

# curl pra artifact de job em repo GitLab privado sem auth falha calado

**Contexto:** script de CI (`sh`/`bash`) que baixa `graph.json`/qualquer artifact de
outra pipeline via `.../jobs/artifacts/<ref>/raw/<path>?job=<name>`, tipicamente
pra comparar delta (nodes/edges, versão anterior, etc.) contra a última run da
`main`.

**Sintoma:** `curl -fsSL -o out.json "$URL"` retorna falha (401/403) em todo
repo privado, mas se o chamador envolve isso num `if curl ...; then ... else
"sem baseline" ...; fi`, o pipeline nunca quebra — só cai sempre no ramo de
fallback. Sem teste cobrindo o shell script, a feature parece "primeira
execução" pra sempre, silenciosamente nunca funciona.

**Causa:** faltou header de autenticação. Endpoint de artifacts de projeto
privado no GitLab exige `JOB-TOKEN: $CI_JOB_TOKEN` (mesmo projeto, disponível
de graça em toda run de CI) ou `PRIVATE-TOKEN: <token pessoal>` (cross-project
ou fora de CI). Sem nenhum dos dois, API responde erro de auth, não 404.

**Solução:**
```sh
curl -fsSL -H "JOB-TOKEN: ${CI_JOB_TOKEN}" \
  -o out.json \
  "${CI_API_V4_URL}/projects/${CI_PROJECT_ID}/jobs/artifacts/main/raw/path/to/file?job=job_name"
```
Pra uso fora de CI (script local, doc de exemplo pro dev), usar
`PRIVATE-TOKEN` com token pessoal escopo `read_api`.

**Evitar futuro:** qualquer `curl` contra API do GitLab (artifacts, jobs,
repository files) dentro de um projeto privado — checar se o header de auth
foi de fato incluído, e testar o caminho de fallback isoladamente (rodar sem
token pra confirmar que ele realmente é alcançado só quando esperado, não
sempre). "Comando dentro de `if` que engole erro" é onde esse tipo de bug se
esconde — revisar com atenção extra quando review pedir "bug silencioso".

**Visto em:** [[daily/2026-08-20]] · MR `devops/719-publish-graphify-knowledge-graph`
(`mailerweb.panel.v2/deploy/ci/publish_graph.sh`)
