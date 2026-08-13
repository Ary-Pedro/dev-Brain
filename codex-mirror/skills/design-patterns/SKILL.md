---
name: design-patterns
description: Catálogo de padrões de projeto aplicado — quando USAR e quando EVITAR (GoF + arquiteturais como Repository, Adapter, Strategy, Factory, Observer). Use ao decidir estrutura de uma solução, refatorar if/switch crescente, ou quando o usuário cita um padrão. Leia ~/devSpace/dev-Brain/know/_principles.md antes. Regra de ouro: padrão resolve dor REAL e repetida; aplicar cedo demais = over-engineering (WET antes de DRY).
---

# /design-patterns — padrão certo na dor certa

Antes: `~/devSpace/dev-Brain/know/_principles.md`. **Não aplique padrão por estética.** Espere a duplicação/variação doer (3º caso). Padrão errado trava o código no formato errado.

## Quando cada um (gatilho → padrão)
- `if tipo==`/`switch` crescendo por feature → **Strategy** (ou polimorfismo). 
- Criar objeto com setup complexo / escolher impl por config → **Factory** / **Builder**.
- Integrar API/lib externa com interface feia ou trocável → **Adapter** (1 por provider; ex.: adapters WhatsApp).
- Acesso a dados isolado da regra → **Repository** (Prisma/ORM só aqui; regra não sabe de SQL).
- Reagir a evento sem acoplar emissor→ouvinte → **Observer** / event bus (ex.: EventBus do panel-v2).
- Passos fixos com etapas variáveis → **Template Method** (com cuidado: herança) ou **Strategy** injetado.
- Envolver comportamento (log/cache/retry) sem mudar o núcleo → **Decorator**.
- Estado complexo com transições → **State Machine** explícita > flags booleanas.

## Quando NÃO (anti-over-engineering)
- Um único caso → função concreta, sem abstração.
- `AbstractFactoryBuilderManager` para 1 uso → smell.
- Padrão que ninguém além de você entende → o time é parte do requisito.

## Saída
Padrão sugerido + a dor que ele remove + custo (indireção). Sempre o **menor** que resolve. Se a dor não existe, diga "não precisa de padrão aqui". Stack: imite o que o repo já usa.
