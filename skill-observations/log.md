# Skill Observations

<!-- 2026-09-01 validation checkpoint: no observations -->

### Observation 1: Preferir capacidade nativa do host antes de adicionar bridge MCP
- **Status:** ACTIONED (2026-09-01) — promovida para [[know/lessons/mcp-host-nativo-antes-de-bridge]]
- **Date:** 2026-09-01
- **Context:** Validação ponta a ponta do Obsidian em Docker.
- **Observation:** Antes de adotar bridge MCP de terceiro, verificar se o plugin host já fornece MCP nativo. Em Docker, separar bind interno do listener e exposição externa: `0.0.0.0` no container pode ser aceitável quando a publicação Docker fica restrita a `127.0.0.1` no host.
- **Candidate:** Melhorar `infra-security` ou criar checklist MCP/container se o padrão reaparecer.

### Observation 2: Política de artefato derivado deve ser explícita por projeto

**Status:** OPEN
**Date:** 2026-09-01
**Context:** Auditoria do doctor do dev-Brain tratava todo project card como dono de um digest próprio. Isso gerava falsos warnings para um workspace que compartilha o grafo de outro projeto e para uma wiki Markdown sem AST útil.
**Observation:** Validadores de estrutura não devem inferir que todo item possui artefato derivado próprio. Metadados pequenos como `graph_policy: none` ou `graph_slug: <slug-compartilhado>` separam ausência real, dispensa intencional e reutilização legítima sem duplicar geração.
**Suggested skill:** code-audit / architecture-modeling — ao validar manifests/cards, modelar explicitamente políticas de artefatos opcionais ou compartilhados antes de reportar ausência.

### Observation 3: Validar aplicativos remotos por comandos e estado persistido

**Status:** ACTIONED (2026-09-01) — promovida para [[know/lessons/validacao-gui-remota-canvas]]
**Date:** 2026-09-01
**Context:** Obsidian desktop executando dentro de container e exibido no navegador pelo Selkies. A árvore de acessibilidade do browser expõe o wrapper remoto, não os elementos internos do Electron.
**Observation:** Quando a aplicação é transmitida como canvas/vídeo, combinar três provas: comando visível na command palette, screenshot do estado funcional e verificação dos arquivos/configurações persistidos. Isso valida carregamento e comportamento sem depender de seletores DOM inexistentes.
**Suggested skill:** qa-review / uiux-basic — adicionar estratégia para GUI remota renderizada como pixels.

### Observation 4: Autosync Git exige baseline limpo antes da ativação

**Status:** OPEN
**Date:** 2026-09-01
**Context:** Ativação de commit/pull/push automático em dois clones já sujos do mesmo vault, um no WSL e outro no Windows.
**Observation:** Antes de ligar autosync Git, salvar patches e arquivos não rastreados, importar conteúdo legítimo entre clones, remover segredos, excluir estado volátil e criar um commit baseline. Ativar o daemon/plugin somente depois de ambos apontarem para o mesmo commit limpo; caso contrário, a primeira rotina automática pode publicar trabalho antigo, credenciais ou ruído de UI.
**Suggested skill:** devops-delivery / infra-security — incluir um gate “dirty multi-clone baseline” em automações Git persistentes.

<!-- 2026-09-01 final sync validation checkpoint: no observations -->

### Observation 5: Repositionamento de hotspots via análise de densidade de bordas

**Status:** OPEN
**Date:** 2026-09-12
**Context:** Sessão de revisão do PDF anotado do projeto a-naty (Microscópio Virtual EIC). Reposicionamento de marcadores em imagens 21 (osso-compacto) e 24-27 (esfregaço-sanguíneo) com base em anotações manuscritas do PDF.
**Observation:** Quando o especialista (Naty) não está disponível para fornecer coordenadas exatas, a análise de densidade de bordas via PIL/Pillow em crops zoom 2x pode fornecer posições aproximadas viáveis para hotspots em imagens histológicas. A abordagem funciona bem para estruturas com alto contraste de textura (sistemas de Havers no osso compacto, células em esfregaço sanguíneo), mas pode falhar em regiões de baixo contraste ou textura homogênea.
**Suggested skill:** task-observer — para futuras sessões de revisão de PDF anotado, automatizar a análise de coordenadas via edge-density detection.
