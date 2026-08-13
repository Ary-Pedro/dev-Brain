---
name: poo
description: Modelagem orientada a objetos de qualidade — encapsulamento, composição sobre herança, coesão/acoplamento, value objects, tell-don't-ask, lei de Demeter. Use ao desenhar classes/domínio, revisar modelagem OO, ou quando o usuário cita "POO", "OOP", "herança vs composição", "modelo de domínio". Leia ~/devSpace/dev-Brain/know/_principles.md, naming.md e code-style.md antes. Pareia com /solid e /design-patterns.
---

# /poo — modelagem OO sólida

Antes: `~/devSpace/dev-Brain/know/_principles.md` + `naming.md` + `code-style.md`. Objeto bom = dado + comportamento que o protege; não saco de getters/setters.

## Princípios operacionais
- **Encapsulamento:** estado privado, invariante garantida pela classe. Sem setter que permita estado inválido. Construtor cria objeto **válido** ou falha.
- **Tell, don't ask:** peça à entidade fazer (`pedido.cancelar()`), não puxe o estado e decida fora. Lógica perto do dado.
- **Composição > herança:** herança só para "é-um" verdadeiro com substituibilidade (Liskov). Reuso → compor/delegar. Herança de implementação = acoplamento rígido.
- **Coesão alta, acoplamento baixo:** classe foca em uma coisa; depende de poucas e por abstração. Lei de Demeter: não `a.b().c().d()`.
- **Value Object:** imutável, igualdade por valor (dinheiro, CPF, e-mail). Tira validação espalhada e "primitivo obsessivo".
- **Entidade vs VO vs Serviço:** identidade+ciclo = entidade; valor sem identidade = VO; operação sem estado natural = serviço.

## Cheiros (smells) → ação
- Anêmico (só getter/setter, regra fora) → mover comportamento pra entidade.
- Primitive obsession (string/CPF, int/dinheiro) → Value Object.
- God class / feature envy / data clump → extrair classe coesa.
- Herança profunda / flag booleana de modo → composição / polimorfismo.

## Saída
Modelo proposto: entidades/VOs/serviços + invariantes + por que. Refactor de smell = menor diff, com teste de caracterização (ver `/refactor`). Stack: `know/{python-django,java-spring,typescript-next}.md`.
