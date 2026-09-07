---
tags: [lesson, testing, pipeline]
keywords: [pipeline, fixture-vazia, falso-positivo, unittest, side-effect, persistencia, caminho-principal]
aliases: [teste-pipeline-fixture-vazia-falso-positivo]
---

# Teste de pipeline passa sem exercitar o caminho principal

**Contexto:** Pipelines que leem entradas, transformam dados e persistem resultados, especialmente quando dependências são mockadas.

**Sintoma:** Teste fica verde ao verificar apenas o tipo do retorno, enquanto a fixture vazia faz a função retornar antes da transformação e da escrita.

**Causa:** Asserção fraca combinada com entrada vazia. O teste confirma o contrato superficial do retorno, não o comportamento que deveria proteger.

**Solução:** Use ao menos uma entrada representativa. Afirme quantidade processada, chamadas essenciais e efeito persistido, incluindo campos contratuais relevantes. Para mocks de banco, configure leituras em sequência e inspecione SQL/parâmetros da escrita.

**Evitar futuro:** Em teste de pipeline, trace explicitamente `entrada → transformação → persistência`. Se qualquer etapa não tiver evidência, cobertura pode ser falso positivo. Confirme também que o teste entra no runner oficial.

**Visto em:** [[daily/2026-09-07]] · stack [[testing]]
