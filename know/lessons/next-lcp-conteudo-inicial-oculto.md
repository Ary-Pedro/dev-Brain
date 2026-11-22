---
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
confidence: high
last_verified: 2026-11-20
token_policy: full
tags: [lesson, frontend, performance, lcp]
keywords: [LCP, framer-motion, opacity, renderização, performance]
---

# Conteúdo principal oculto por animação atrasa LCP

**Contexto:** página Next.js com texto principal gerado no servidor e animação de entrada controlada no cliente.
**Sintoma:** a medição de LCP apontou tempo alto de renderização apesar de resposta HTTP rápida.
**Causa:** o contêiner do título começava com opacidade zero e só ficava visível após hidratação e animação.
**Solução:** tornar o conteúdo principal visível no HTML inicial e preservar animações nas interações e seções posteriores.
**Limites:** resultados dependem do navegador, CPU, rede e execução; comparar medições em condições equivalentes e não tratá-las como dados de usuários reais.
**Visto em:** [[daily/2026-11-20]].
**Medição adicional:** inicializar o navegador antes da amostra e desativar o cache evita confundir o tempo de abertura de um processo frio com o tempo de resposta do servidor. Comparar sempre condições equivalentes; veja [[daily/2026-11-21]].
