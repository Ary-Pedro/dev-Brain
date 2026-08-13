---
name: refactor
description: Workflow de refatoração SEGURA — rede de testes de caracterização, passos pequenos reversíveis, verde a cada passo, catálogo de refactorings. Use ao melhorar código sem mudar comportamento, pagar dívida técnica, ou quando o usuário cita "refatorar", "limpar", "dívida técnica". Leia ~/devSpace/dev-Brain/know/{testing,code-style,_principles}.md antes. Refactor NÃO muda comportamento — se mudou, é feature/fix, não refactor.
---

# /refactor — refatorar sem quebrar

Antes: `~/devSpace/dev-Brain/know/testing.md` + `code-style.md` + `_principles.md`. Refactor = mudar estrutura, **preservar comportamento**.

## Workflow (não pule)
1. **Rede primeiro.** Há teste cobrindo o trecho? Se não, escreva **teste de caracterização** (fixa o comportamento ATUAL, mesmo que feio) antes de tocar. Sem rede = não refatora.
2. **Passos pequenos e reversíveis.** Um refactoring por vez (extrair função → renomear → mover). Rode teste a cada passo. Verde sempre. Commit por passo.
3. **Não misture** refactor com feature/fix no mesmo diff. Separa o ruído.
4. **Pare quando parou de doer.** Refactor serve a uma mudança/leitura concreta, não à perfeição.

## Catálogo (smell → refactoring)
- Função longa → Extract Function (na ordem de uso, §code-style).
- Aninhamento ≥3 / else após return → Guard Clauses (early return).
- Duplicação (3ª vez) → Extract + parametrizar o eixo que varia.
- Classe anêmica / feature envy → Move Method (perto do dado, ver `/poo`).
- Primitivo obsessivo → Introduce Value Object.
- `if tipo==` → Replace Conditional with Polymorphism (ver `/design-patterns`).
- Parâmetro booleano de modo → Split em duas funções.

## Saída
Plano em passos (cada um verde) + qual rede de teste cobre + diff mínimo por passo. Se faltar teste, o passo 0 é criá-lo. Cite a nota aplicada.
