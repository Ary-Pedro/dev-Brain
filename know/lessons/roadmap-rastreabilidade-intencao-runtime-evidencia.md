---
tags: [lesson, architecture, qa]
keywords: [roadmap, rastreabilidade, histórico-git, runtime, evidência, dod, snapshot]
aliases: [roadmap-rastreabilidade-intencao-runtime-evidencia]
---

# Roadmap deve reconciliar intenção, runtime e evidência

**Contexto:** auditorias de roadmap em projetos que evoluíram por muitos commits, documentos históricos e provas manuais.

**Sintoma:** o plano parece completo, mas repete afirmações antigas, chama cobertura mockada de LIVE ou trata implementação parcial como capacidade concluída.

**Causa:** histórico, documentação normativa, código atual e evidência executada foram lidos como fontes equivalentes. Cada um responde uma pergunta diferente.

**Solução:**
1. inventariar commits e textos normativos;
2. localizar pivôs de produto e arquitetura no histórico;
3. confrontar cada conceito com implementação e artefato atual;
4. registrar matriz `conceito → evidência → estado honesto → DoD`;
5. transformar princípios essenciais em invariantes de regressão;
6. validar hashes, links, contagens e claims críticos;
7. separar explicitamente meta, snapshot histórico e prova executada.

**Evitar futuro:** não fechar marco por nome de spec, quantidade de arquivos, HTTP 200 ou relatório antigo. Exigir comando, commit, ambiente, resultado, skips, fixture e artefato verificável.

**Visto em:** [[daily/2026-09-07]] · stack [[testing]]
