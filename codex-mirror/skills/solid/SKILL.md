---
name: solid
description: Aplica e audita os 5 princípios SOLID em código OO (Python/Java/TypeScript). Use ao projetar uma classe/módulo, revisar design, ou quando o usuário cita "SOLID", "responsabilidade única", "inversão de dependência", "acoplamento". Complementa as notas de engenharia do dev-Brain — leia ~/devSpace/dev-Brain/know/_principles.md e code-style.md antes. Não é regra cega: SOLID serve à mudança barata, não à cerimônia.
---

# /solid — aplicar & auditar SOLID

Antes: leia `~/devSpace/dev-Brain/know/_principles.md` + `code-style.md`. SOLID existe para **tornar a mudança barata**, não para encher de interface. Em dúvida, YAGNI vence ([[_principles]]).

## Os 5 (checagem rápida + cheiro)
- **S — Single Responsibility:** uma classe muda por **um** motivo/ator. Cheiro: "e" no nome, métodos que não compartilham campos, mistura de I/O + regra + formatação. → extrair.
- **O — Open/Closed:** estender sem editar o existente. Cheiro: `if tipo == ...` crescendo a cada feature. → polimorfismo/strategy. (Mas só quando a variação já existe — não preveja.)
- **L — Liskov:** subtipo substitui o pai sem surpresa. Cheiro: override que lança `NotSupported`, checa `isinstance`, ou enfraquece contrato. → repensar herança (ver `/poo`: composição > herança).
- **I — Interface Segregation:** cliente não depende de método que não usa. Cheiro: interface "gorda", implementação com metade `pass`. → quebrar em papéis.
- **D — Dependency Inversion:** dependa de abstração, injete o concreto. Cheiro: `new`/import de infra dentro da regra de negócio. → injetar (construtor/param).

## Aplicação por stack
- **Django:** regra em `services`/`selectors` (S), gateway externo atrás de interface injetada (D), evitar `if provider==` → adapter por provider (O). Ver `know/python-django.md`.
- **Spring:** já é DI nativo — injete interface, não a impl; `@Service` coeso (S). Ver `know/java-spring.md`.
- **TS/Next:** funções puras + injeção por parâmetro; tipos como contrato (I). Ver `know/typescript-next.md`.

## Saída
Para cada violação: princípio · arquivo:linha · por que dói · refactor mínimo. Não force os 5 onde não há dor de mudança real.
