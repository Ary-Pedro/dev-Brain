---
tags: [lesson, mcp, infra-security]
keywords: [mcp, bridge, plugin-host, docker, localhost, bind, autenticação]
aliases: [mcp-host-nativo-antes-de-bridge]
---

# Preferir MCP nativo do host antes de adicionar bridge

**Contexto:** Um aplicativo ou plugin já expõe recursos e ferramentas MCP, enquanto existe a opção de adicionar outra bridge intermediária.

**Sintoma:** A arquitetura ganha processo, configuração, segredo e superfície de rede adicionais sem necessidade comprovada.

**Causa:** A integração é desenhada antes de inventariar capacidades nativas do host e seus limites de rede.

**Solução:** Primeiro testar `initialize`, listar capabilities/tools e executar uma operação reversível pelo MCP nativo. Em container, avaliar separadamente o bind interno e a publicação no host; manter a porta publicada apenas em `127.0.0.1`, exigir autenticação e não versionar o segredo.

**Evitar futuro:** Adicionar bridge somente quando existir lacuna funcional concreta, registrando benefício, risco e fronteira de confiança.

**Visto em:** [[daily/2026-09-01]] · stack [[docker-port-already-allocated]]
