# Keyword Routing — Antigravity

> Consulte SEMPRE /home/pedroczar/devSpace/dev-Brain/ em caso de dúvidas.
> routing.md do dev-Brain tem precedência sobre este arquivo.

## Regra principal
1. Tarefa em ~/devSpace/mailerWeb/ → agent mailerweb-bridge + read mailerweb-brain
2. Qualquer outra tarefa → dev-Brain know/ primeiro
3. Conflito de padrão → dev-Brain VENCE

## Mapeamento de keywords → agentes/skills

| Keyword | Agente/Skill |
|---------|-------------|
| arquitetura, estruturar, tradeoff, design | architect |
| django, python, orm, views, models | builder (dev-django) |
| next, react, typescript, frontend | builder (dev-next) |
| spring, java, bean, jpa | builder (dev-spring) |
| banco, schema, migration, index | dba |
| QA, revisar, go/no-go, teste | auditor + qa-review |
| segurança, auth, token, injection | auditor + infra-security |
| overengineering, simplificar, cortar | ponytail |
| obsidian, vault, frontmatter, wikilink | skill obsidian |
| journal, fim de sessão, registrar, lição | skill journal → dev-Brain/daily/ |
| figma, wireframe, ux | uiux |
| deploy, ci/cd, docker, infra | devops-delivery |

## Regras de fim de sessão (obrigatório)
- Ao final de TODA tarefa não trivial: executar padrão journal
- Gravar em ~/devSpace/dev-Brain/daily/YYYY-MM-DD.md
- Extrair lições em ~/devSpace/dev-Brain/know/lessons/
- Commit no dev-Brain: git add + git commit semântico + git push
