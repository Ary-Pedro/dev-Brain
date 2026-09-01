#!/usr/bin/env python3
"""Monta pacote de contexto mínimo para uma tarefa, sem despejar o vault."""
from __future__ import annotations

import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent

STACK_NOTES = {
    "django": "python-django",
    "python": "python-django",
    "spring": "java-spring",
    "java": "java-spring",
    "next": "typescript-next",
    "nextjs": "typescript-next",
    "typescript": "typescript-next",
    "react": "typescript-next",
    "vite": "typescript-next",
}
STACK_FAMILIES = {
    "python": {"python", "django", "celery", "pytest", "drf"},
    "javascript": {"javascript", "typescript", "next", "nextjs", "react", "vite", "node"},
    "java": {"java", "spring"},
}


def fm(text: str) -> dict[str, str]:
    match = re.match(r"---\r?\n(.*?)\r?\n---", text, re.DOTALL)
    data: dict[str, str] = {}
    if match:
        for line in match.group(1).splitlines():
            item = re.match(r"([A-Za-z_][A-Za-z0-9_-]*):\s*(.*)", line)
            if item:
                data[item.group(1)] = item.group(2).strip()
    return data


def technical_families(text: str) -> set[str]:
    tokens = set(re.findall(r"[a-z0-9]+", text.lower()))
    return {family for family, markers in STACK_FAMILIES.items() if tokens & markers}


def include_lesson(scope: str, lesson_fm: dict[str, str], slug: str, is_mailerweb: bool, project_families: set[str]) -> bool:
    if scope == slug or (is_mailerweb and scope == "mailerweb"):
        return True
    if scope != "cross-repo":
        return False
    lesson_text = " ".join((lesson_fm.get("tags", ""), lesson_fm.get("keywords", "")))
    lesson_families = technical_families(lesson_text)
    return not lesson_families or bool(project_families & lesson_families)


def build_packet(slug: str, task: str, root: pathlib.Path = ROOT) -> str:
    slug = slug.removesuffix("-proj")
    card_path = root / "projects" / f"{slug}-proj.md"
    if not card_path.exists():
        raise FileNotFoundError(f"Sem card projects/{slug}-proj.md. Crie via templates/project-card.md.")

    card = fm(card_path.read_text(encoding="utf-8"))
    stack = card.get("stack", "").strip("[]")
    weight = card.get("token_weight", "?")
    domain = card.get("domain_brain", "(nenhum)")
    is_mailerweb = "mailerweb" in (card.get("scope", "") + domain).lower()
    project_families = technical_families(stack)

    rules = {note for marker, note in STACK_NOTES.items() if marker in re.findall(r"[a-z0-9]+", stack.lower())}

    lessons = []
    for path in sorted((root / "know" / "lessons").glob("*.md")):
        if path.name == "README.md":
            continue
        lesson_fm = fm(path.read_text(encoding="utf-8"))
        if include_lesson(lesson_fm.get("scope", ""), lesson_fm, slug, is_mailerweb, project_families):
            lessons.append(path.stem)

    decisions = [path.stem for path in sorted((root / "decisions").glob("[0-9]*.md"))]
    return f"""# Context Packet — {slug}

## Tarefa
{task}

## Projeto / domínio
- Projeto: [[{slug}-proj|{slug}]] · stack: {stack} · token_weight: **{weight}**
- Domínio: {"mailerweb-brain via [[mailerweb-bridge]] (READ-ONLY)" if is_mailerweb else "independente — só dev-Brain, NÃO citar MailerWeb"}
- Mapa/estrutura: [[{slug}]] · grafo: [[{slug}-grafo]] · digest: graph/{slug}.digest.json

## Regras aplicáveis (know/)
{chr(10).join(f"- [[{rule}]]" for rule in sorted(rules)) or "- (genéricas)"}
- universais: [[_principles]] [[code-style]] [[naming]] [[testing]] [[error-handling]] [[security]]

## Arquivos prováveis
- (preencher após digest/graphify query — NÃO abrir repo inteiro)

## Lições relacionadas
{chr(10).join(f"- [[{lesson}]]" for lesson in lessons) or "- (nenhuma)"}

## Decisões relacionadas
{chr(10).join(f"- [[{decision}]]" for decision in decisions) or "- (nenhuma)"}

## Não fazer
- NÃO abrir repo inteiro nem graph.json cru (use digest + graphify query).
{"- NÃO escrever no mailerweb-brain (read-only). NÃO duplicar domínio aqui." if is_mailerweb else "- NÃO citar apps/fluxos/regras MailerWeb (anti-alucinação)."}

## Orçamento de contexto
**{weight}** — {"crítico: exigir plano antes de ler mais; bridge+digest+query, nunca repo inteiro" if weight in ("crítico", "critico") else "alto: delegar/digest" if weight == "alto" else "médio: digest + graphify query dirigida" if weight in ("médio", "medio") else "baixo: resumo + ~2 notas"}
"""


def main(argv: list[str] | None = None) -> int:
    args = sys.argv[1:] if argv is None else argv
    if not args:
        print('uso: context-packet.py <slug> "<tarefa>"')
        return 2
    try:
        print(build_packet(args[0], args[1] if len(args) > 1 else "(descreva a tarefa)"))
    except FileNotFoundError as error:
        print(f"# Context Packet\n\n⚠️ {error}")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
