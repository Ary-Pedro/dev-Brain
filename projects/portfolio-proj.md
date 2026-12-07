---
type: project
project: Portfolio
scope: portfolio
repo_path: D:/Usuarios/KzAryan/Documents/programar/Portfolio
stack: [typescript, nextjs, react, tailwindcss]
brain_policy: dev-brain
write_policy: dev-brain-only
domain_brain: (nenhum)
status: active
priority: medium
token_weight: baixo
source: human+repository
audience: ai
confidence: high
last_verified: 2026-11-22
token_policy: summary-first
tags: [project, portfolio, nextjs, react]
operational_project: "[[work/projects/Portfolio/Portfolio]]"
up: "[[00-index]]"
---

# Portfolio — guia do projeto

## Objetivo

Site de portfólio profissional que apresenta o perfil, as tecnologias e os projetos do autor e oferece caminhos para contato. A página inclui busca e filtros de projetos e alternância entre temas claro e escuro. Os dados tipados dos projetos e os filtros estão em `lib/projects.ts`. Projeto operacional: [[work/projects/Portfolio/Portfolio]].

## Contexto confirmado

- Repositório: `D:/Usuarios/KzAryan/Documents/programar/Portfolio`.
- Next.js 16, React 19, TypeScript e Tailwind CSS 3, conforme `package.json`.
- Entradas e componentes: `app/`, `components/`, `hooks/`, `lib/` e `public/`.
- Scripts disponíveis: `npm run dev`, `npm run build` e `npm start`.
- O catálogo em `lib/projects.ts` tem 39 cards agrupados por experiência profissional, projetos autônomos, pessoais/práticos e acadêmicos; ordena períodos conhecidos e permite ajustar a posição de cards relacionados; um projeto acadêmico fixado aparece primeiro dentro do seu grupo.
- Imagens versionadas em `public/images/projetos/v1/`, `v2/` e `v3/`; o cache imutável é configurado em `next.config.mjs` e cada alteração exige novo caminho de versão.
- O build verifica TypeScript; `npm ci --dry-run` passou sem `--legacy-peer-deps` após atualização de dependências. O projeto não tem lint configurado.
- Idiomas: português brasileiro, inglês, espanhol e chinês simplificado com seletor no cabeçalho; traduções estáticas em `lib/translations.json`, escolha no navegador e busca sobre textos traduzidos. As traduções automáticas ainda precisam de revisão linguística.
- Grafo local do código: [[portfolio-grafo]], gerado com extração AST antes desta atualização; pode estar desatualizado e não inclui análise semântica de documentos ou imagens.

## Ao trabalhar

Leia as instruções locais e o código relacionado antes de alterar; procure experiências relevantes em [[codex-memoria]]. Execute apenas as verificações autorizadas e proporcionais ao pedido.
