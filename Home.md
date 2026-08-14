---
type: moc
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: human
status: active
last_verified: 2026-08-13
token_policy: full
tags: [meta, moc, home]
---

# 🏠 dev-Brain

> [!tip] Uma porta, uma decisão, um destino
> Se você está procurando onde algo mora, comece aqui e siga a coluna da direita. Nada de abrir pasta por pasta.

## O que você quer fazer agora?

| Intenção | Vá para |
|---|---|
| Escrever uma ideia solta | `NOTAS/` — `Ctrl+N` já cai lá, com frontmatter pronto |
| Registrar o dia | `Ctrl+P` → *Daily note* — nasce em `daily/` |
| Ver o que estou tocando | [[tasks-board]] — Kanban, é a **única** lista de tarefa |
| Ver correção/débito aberto | [[pending-board]] |
| Decidir **como** codar algo | [[routing]] → `know/` |
| Entender um projeto | [[projects-board]] → card → mapa → grafo |
| Achar a ferramenta certa | [[_toolbox]] · [[_esteira]] |
| Saber o que é este vault | [[README]] · inventário em [[00-index]] |

## Entender um projeto — sempre nesta ordem

Três arquivos por projeto, papéis diferentes. Ler fora de ordem é o que fazia tudo parecer perdido:

1. **`projects/<slug>-proj.md`** — card operacional: stack, `repo_path`, peso de contexto, tamanho do grafo. **Comece aqui.**
2. **`map/<slug>.md`** — mapa humano: o que o projeto faz, decisões, armadilhas.
3. **`graph/<slug>-grafo.md`** — saída do Graphify: estrutura real do código, god nodes, comunidades.

Exemplo: `prontuario` → [[prontuario-proj]] → [[prontuario]] → [[prontuario-grafo]].

## Os dois cérebros

```
dev-Brain        = COMO trabalhar (padrão, estratégia, aprendizado)   → escrita liberada
mailerweb-brain  = O QUE existe no MailerWeb (domínio, apps, regras)  → SOMENTE LEITURA
```

Regra completa em [[routing]]. O `mailerweb-brain` nunca é escrito daqui — `scripts/doctor.py` verifica a cada execução.

## Estrutura

| Pasta | O que guarda |
|---|---|
| `NOTAS/` | ideia solta, rascunho, captura rápida |
| `daily/` | uma nota por dia de trabalho |
| `know/` | padrão de engenharia — `lessons/`, `corrections/` |
| `projects/` | card operacional por projeto |
| `map/` | mapa humano por projeto |
| `graph/` | saída do Graphify + digests |
| `dashboards/` | Kanban e consultas Dataview |
| `decisions/` | ADR — decisão com justificativa |
| `templates/` | modelos aplicados automaticamente por pasta |
| `agents/` · `automation/` · `scripts/` | como o assistente opera |

## Atalhos

| Tecla | Faz |
|---|---|
| `Ctrl + N` | nova nota (cai em `NOTAS/`) |
| `Ctrl + O` | abrir nota |
| `Ctrl + P` | paleta de comandos |
| `Ctrl + ,` | configurações |
| `Ctrl + E` | alternar edição/leitura |

## Manutenção

```bash
cd ~/devSpace/dev-Brain
python3 scripts/doctor.py                    # saúde do vault (frontmatter, links, cards)
bash scripts/add-plugin.sh --list            # plugins instalados
bash scripts/add-plugin.sh owner/repo        # instalar plugin (Obsidian FECHADO)
bash scripts/install-plugins.sh              # restaurar binários após clone
```

> [!warning] Obsidian fechado para mexer em `.obsidian/*.json`
> O Obsidian reescreve esses arquivos a partir da memória; editar com o app aberto perde a alteração sem aviso. Só `snippets/*.css` é seguro com ele aberto.

Tema: **Minimal**, acento `#8b5cf6`. Ajustes em Configurações → Style Settings / Minimal Theme Settings.
