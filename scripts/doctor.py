#!/usr/bin/env python3
"""Validador determinístico de saúde do vault dev-Brain.

Perfis:
- canônico: frontmatter completo e enums válidos;
- legado: dailies e lessons importadas geram warning, não centenas de falsos erros;
- exceção: runtime, templates e espelhos são declarados e ignorados.

Uso:
    python3 scripts/doctor.py
    python3 scripts/doctor.py --strict
    python3 scripts/doctor.py --json
"""
from __future__ import annotations

import argparse
from collections import Counter
import json
import pathlib
import re
from typing import Iterable

ROOT = pathlib.Path(__file__).resolve().parent.parent

REQUIRED = ("type", "scope", "brain_policy", "write_policy", "audience", "source", "status")
TYPES = {"project", "lesson", "correction", "decision", "note", "session", "agent", "moc", "meta"}
AUDIENCE = {"ai", "human", "both"}
WRITE_POLICY = {"dev-brain-only", "read-only"}
BRAIN_POLICY = {"dev-brain", "mailerweb-brain-ref", "read-domain-from-mailerweb-brain"}
STATUS = {"draft", "active", "stable", "deprecated"}

EXCLUDED_ROOTS = {
    ".claude",
    ".obsidian",
    ".serena",
    ".sync",
    "assets",
    "codex-mirror",
    "skill-observations",
    "templates",
    "work",
}
EXCLUDED_NAMES = {
    ".agents.md",
    "AGENTS.md",
    "CLAUDE.md",
    "GRAPH_REPORT.md",
    "cross-cutting-principles.md",
}
PLACEHOLDER_LINKS = {"a", "adr-xxxx", "b", "nome", "nota", "wikilinks", "x", "y"}
LINKABLE_EXTENSIONS = {".md", ".base", ".canvas", ".svg", ".png", ".jpg", ".jpeg", ".webp", ".gif", ".pdf"}


def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true", help="trata warnings como erro")
    parser.add_argument("--json", action="store_true", dest="as_json", help="emite relatório JSON")
    parser.add_argument("--verbose", action="store_true", help="lista também warnings legados repetitivos")
    return parser.parse_args(argv)


def is_exception(rel: str) -> str | None:
    """Retorna motivo explícito para arquivos fora do schema canônico."""
    path = pathlib.PurePosixPath(rel)
    if path.name in EXCLUDED_NAMES:
        return "arquivo operacional/artefato"
    if path.parts and path.parts[0] in EXCLUDED_ROOTS:
        root = path.parts[0]
        if root == "codex-mirror":
            return "espelho externo"
        if root == "templates":
            return "modelo com placeholders"
        if root == "work":
            return "documento operacional gerenciado por plugin"
        return "runtime/asset operacional"
    return None


def validation_profile(rel: str) -> str:
    """Distingue notas canônicas de formatos históricos aceitos."""
    path = pathlib.PurePosixPath(rel)
    if path.parts and path.parts[0] == "daily":
        return "daily-legado"
    if len(path.parts) >= 2 and path.parts[:2] == ("know", "lessons"):
        return "lesson-legada"
    return "canonico"


def parse_fm(text: str) -> dict[str, str] | None:
    """Parser YAML superficial suficiente para presença/enums, sem dependência externa."""
    text = text.lstrip("\ufeff")
    match = re.match(r"---\r?\n(.*?)\r?\n---(?:\r?\n|$)", text, re.DOTALL)
    if not match:
        return None
    frontmatter: dict[str, str] = {}
    for line in match.group(1).splitlines():
        item = re.match(r"([A-Za-z_][A-Za-z0-9_-]*):\s*(.*)", line)
        if item:
            frontmatter[item.group(1)] = item.group(2).strip()
    return frontmatter


def strip_code(text: str) -> str:
    """Remove blocos e trechos inline antes de validar wikilinks."""
    without_fences = re.sub(r"```.*?```", " ", text, flags=re.DOTALL)
    return re.sub(r"`[^`\n]*`", " ", without_fences)


def digest_slug(project_slug: str, frontmatter: dict[str, str]) -> str | None:
    """Resolve política de grafo: próprio, compartilhado ou dispensado."""
    if frontmatter.get("graph_policy") == "none":
        return None
    return frontmatter.get("graph_slug") or project_slug


def add_grouped(items: list[str], rel: str, message: str) -> None:
    items.append(f"{rel}: {message}")


def validate_frontmatter(rel: str, text: str, fm: dict[str, str] | None, errors: list[str], warns: list[str]) -> None:
    profile = validation_profile(rel)
    if profile != "canonico":
        if fm is None:
            add_grouped(warns, rel, f"{profile} sem frontmatter; preservado como histórico")
            return
        missing = [field for field in REQUIRED if field not in fm]
        if missing:
            add_grouped(warns, rel, f"{profile} usa schema reduzido; faltam {', '.join(missing)}")
    else:
        if fm is None:
            add_grouped(errors, rel, "SEM frontmatter")
            return
        for field in REQUIRED:
            if field not in fm:
                add_grouped(errors, rel, f"falta campo obrigatório '{field}'")

    if fm is None:
        return
    enum_checks = (
        ("type", TYPES),
        ("audience", AUDIENCE),
        ("write_policy", WRITE_POLICY),
        ("brain_policy", BRAIN_POLICY),
    )
    for field, allowed in enum_checks:
        value = fm.get(field)
        if value and value not in allowed:
            add_grouped(errors, rel, f"{field} inválido '{value}' (∉ {sorted(allowed)})")
    status = fm.get("status")
    if status and status not in STATUS:
        add_grouped(warns, rel, f"status fora do padrão '{status}'")
    if fm.get("audience") in {"ai", "both"} and "token_policy" not in fm:
        add_grouped(warns, rel, f"audience={fm.get('audience')} sem token_policy")


def build_resolvable(
    root: pathlib.Path,
    cache: dict[pathlib.Path, tuple[str, str, dict[str, str] | None]],
) -> set[str]:
    """Monta nomes aceitos em wikilinks, incluindo anexos e Bases nativas."""
    names: set[str] = set()
    for path, (_, _, fm) in cache.items():
        names.add(path.stem.lower())
        names.add(path.name.lower())
        if fm and fm.get("aliases"):
            names.update(alias.lower() for alias in re.findall(r"[\w\-./]+", fm["aliases"]))
    for path in root.rglob("*"):
        if path.is_file() and path.suffix.lower() in LINKABLE_EXTENSIONS:
            names.add(path.stem.lower())
            names.add(path.name.lower())
    return names


def validate_links(rel: str, text: str, resolvable: set[str], warns: list[str]) -> None:
    for raw in re.findall(r"\[\[([^\]]+)\]\]", strip_code(text)):
        target = raw.split("|", 1)[0].split("\\", 1)[0].split("#", 1)[0].split("^", 1)[0].strip()
        if not target or "<%" in target or "<" in target:
            continue
        base = target.split("/")[-1].lower()
        if base not in PLACEHOLDER_LINKS and base not in resolvable:
            add_grouped(warns, rel, f"wikilink possivelmente quebrado [[{target}]]")


def group_by_root(items: Iterable[str]) -> dict[str, int]:
    roots = []
    for item in items:
        rel = item.split(": ", 1)[0]
        roots.append(rel.split("/", 1)[0])
    counts = Counter(roots)
    return dict(sorted(counts.items(), key=lambda pair: (-pair[1], pair[0])))


def group_legacy_warnings(items: Iterable[str]) -> dict[str, int]:
    """Resume ruído conhecido sem esconder os detalhes do relatório JSON."""
    counts: Counter[str] = Counter()
    for item in items:
        if ": daily-legado " in item:
            counts["dailies legadas"] += 1
        elif ": lesson-legada " in item:
            counts["lessons legadas"] += 1
    return dict(sorted(counts.items()))


def is_legacy_warning(item: str) -> bool:
    return ": daily-legado " in item or ": lesson-legada " in item


def run(root: pathlib.Path = ROOT) -> dict[str, object]:
    markdown = sorted(root.rglob("*.md"))
    errors: list[str] = []
    warns: list[str] = []
    exceptions: list[str] = []
    cache: dict[pathlib.Path, tuple[str, str, dict[str, str] | None]] = {}

    for path in markdown:
        rel = path.relative_to(root).as_posix()
        reason = is_exception(rel)
        if reason:
            exceptions.append(f"{rel}  ({reason})")
            continue
        text = path.read_text(encoding="utf-8", errors="ignore")
        cache[path] = (rel, text, parse_fm(text))

    resolvable = build_resolvable(root, cache)
    for rel, text, fm in cache.values():
        validate_frontmatter(rel, text, fm, errors, warns)
        validate_links(rel, text, resolvable, warns)

    projects = root / "projects"
    if projects.exists():
        for path in projects.glob("*.md"):
            rel, _, fm = cache.get(path, (path.relative_to(root).as_posix(), "", None))
            if not fm or fm.get("type") != "project":
                continue
            slug = path.stem.removesuffix("-proj")
            repo_path = (fm.get("repo_path") or "").replace("~", str(pathlib.Path.home()), 1)
            if repo_path and not pathlib.Path(repo_path).exists():
                add_grouped(warns, rel, f"repo_path não existe no disco ({fm.get('repo_path')})")
            expected_slug = digest_slug(slug, fm)
            if expected_slug:
                digest = root / "graph" / f"{expected_slug}.digest.json"
                if not digest.exists():
                    add_grouped(warns, rel, f"sem digest em graph/{expected_slug}.digest.json")

    mailerweb_brain = pathlib.Path.home() / "devSpace/mailerWeb/mailerweb-brain"
    return {
        "notes_total": len(markdown),
        "notes_validated": len(cache),
        "errors": errors,
        "warnings": warns,
        "exceptions": exceptions,
        "errors_by_root": group_by_root(errors),
        "warnings_by_root": group_by_root(warns),
        "legacy_warnings": group_legacy_warnings(warns),
        "mailerweb_brain": "OK (não tocado por dev-Brain)" if mailerweb_brain.exists() else "ausente",
    }


def print_text(report: dict[str, object], strict: bool, verbose: bool = False) -> None:
    errors = report["errors"]
    warnings = report["warnings"]
    exceptions = report["exceptions"]
    print(
        "=== dev-brain doctor === "
        f"notas={report['notes_total']} validadas={report['notes_validated']} "
        f"erros={len(errors)} warnings={len(warnings)} exceções={len(exceptions)}"
    )
    print(f"mailerweb-brain read-only: {report['mailerweb_brain']}")
    print(f"erros por raiz: {report['errors_by_root'] or '{}'}")
    print(f"warnings por raiz: {report['warnings_by_root'] or '{}'}")
    if report["legacy_warnings"]:
        summary = ", ".join(f"{count} {label}" for label, count in report["legacy_warnings"].items())
        print(f"legado preservado: {summary} (detalhes: --verbose ou --json)")

    if errors:
        print("\n## ERROS")
        for item in errors:
            print("  ✗", item)
    if warnings:
        print("\n## WARNINGS")
        visible_warnings = warnings if verbose else [item for item in warnings if not is_legacy_warning(item)]
        for item in visible_warnings:
            print("  ⚠", item)
        hidden = len(warnings) - len(visible_warnings)
        if hidden:
            print(f"  · {hidden} warnings legados resumidos acima")
    print(f"\n## EXCEÇÕES DECLARADAS ({len(exceptions)})")
    for item in exceptions[:40]:
        print("  ·", item)

    exit_code = 1 if errors or (strict and warnings) else 0
    print(f"\nexit {exit_code}")


def main(argv: list[str] | None = None) -> int:
    args = parse_args(argv)
    report = run()
    exit_code = 1 if report["errors"] or (args.strict and report["warnings"]) else 0
    if args.as_json:
        print(json.dumps(report, ensure_ascii=False, indent=2))
    else:
        print_text(report, args.strict, args.verbose)
    return exit_code


if __name__ == "__main__":
    raise SystemExit(main())
