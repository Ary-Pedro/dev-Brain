---
tags: [lesson, documentation, architecture]
keywords: [documentation, single-source-of-truth, readme, roadmap, historical-docs]
aliases: [documentation-canonical-entrypoint]
---

# Documentação distribuída precisa de uma entrada canônica

**Contexto:** projeto possui README, plano mestre, planejamento, plano de testes, documentos de produto/design e relatórios históricos.

**Sintoma:** arquivos diferentes se declaram canônicos, instruções antigas permanecem acionáveis e leitores confundem implementação, intenção e evidência histórica.

**Causa:** cada fase adiciona documento sem redefinir prioridade, vigência e responsabilidade dos anteriores.

**Solução:** escolher uma entrada canônica curta o bastante para orientar e completa o bastante para operar. Nela, registrar estado datado, arquitetura, execução, gaps, roadmap e ordem explícita de verdade. Manter documentos especializados, mas marcar no topo seu papel complementar ou histórico. Relatório antigo nunca equivale a teste atual.

**Evitar futuro:** toda mudança de direção atualiza primeiro entrada canônica; documento novo precisa declarar escopo, vigência e relação com fonte principal.

**Visto em:** [[daily/2026-08-31]] · stack [[architecture]]
