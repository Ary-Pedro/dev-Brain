#!/usr/bin/env python3
"""fix-frontmatter.py — injeta os campos obrigatórios ausentes no frontmatter.

O `doctor.py` exige 7 campos em toda nota curada. Boa parte das notas nasceu antes
do schema e só tem `tags`/`keywords`/`aliases`. Este script completa o que falta,
inferindo o valor pela pasta — e NUNCA sobrescreve campo já preenchido.

    python3 scripts/fix-frontmatter.py            # dry-run: mostra o que faria
    python3 scripts/fix-frontmatter.py --apply    # grava

A causa raiz (nota nova nascendo sem schema) é resolvida pelo Templater com
template por pasta; este script só paga o passivo.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
APPLY = "--apply" in sys.argv

REQUIRED = ["type", "scope", "brain_policy", "write_policy", "audience", "source", "status"]
# Não é obrigatório, mas o doctor avisa quando falta em nota lida por IA:
# sem ele o context-packet não sabe se pode carregar a nota inteira.
RECOMMENDED = ["token_policy"]

# Mesmas exceções do doctor.py: artefato bruto, runtime e modelo não são nota curada.
SKIP_DIRS = {".obsidian", ".sync", "templates", "codex-mirror", "graph"}
SKIP_NAMES = {"GRAPH_REPORT.md"}

# Default por pasta. O que não casar cai em DEFAULT.
BY_FOLDER = {
    "daily":            {"type": "session",    "scope": "global",     "audience": "human", "source": "ai"},
    "know/lessons":     {"type": "lesson",     "scope": "cross-repo", "audience": "both",  "source": "ai"},
    "know/corrections": {"type": "correction", "scope": "cross-repo", "audience": "both",  "source": "ai"},
    "know":             {"type": "note",       "scope": "global",     "audience": "ai",    "source": "human"},
    "decisions":        {"type": "decision",   "scope": "global",     "audience": "both",  "source": "human"},
    "projects":         {"type": "project",    "audience": "ai",      "source": "human"},
    "map":              {"type": "note",       "audience": "ai",      "source": "human"},
    "agents":           {"type": "agent",      "scope": "global",     "audience": "ai",    "source": "human"},
    "dashboards":       {"type": "moc",        "scope": "global",     "audience": "human", "source": "ai"},
    "automation":       {"type": "note",       "scope": "global",     "audience": "ai",    "source": "human"},
    "docker":           {"type": "note",       "scope": "global",     "audience": "ai",    "source": "human"},
    "NOTAS":            {"type": "note",       "scope": "global",     "audience": "both",  "source": "human"},
}
DEFAULT = {"type": "note", "scope": "global", "audience": "both", "source": "ai"}
FIXED = {
    "brain_policy": "dev-brain",
    "write_policy": "dev-brain-only",
    "status": "active",
    "token_policy": "summary-first",
}


def defaults_for(rel: str) -> dict:
    """Melhor casamento de pasta (mais específico primeiro), + os campos fixos."""
    best = DEFAULT
    best_len = -1
    for folder, vals in BY_FOLDER.items():
        if rel.startswith(folder + "/") and len(folder) > best_len:
            best, best_len = vals, len(folder)
    out = dict(FIXED)
    out.update(best)
    # projects/ e map/ são por projeto: o scope é o slug do arquivo.
    if "scope" not in out:
        slug = Path(rel).stem.replace("-proj", "")
        out["scope"] = slug
    return out


def split_frontmatter(text: str):
    """Devolve (linhas_do_fm, corpo). fm=None quando não há bloco."""
    m = re.match(r"---\n(.*?)\n---\n?", text, re.DOTALL)
    if not m:
        return None, text
    return m.group(1).splitlines(), text[m.end():]


def present_keys(fm_lines) -> set:
    keys = set()
    for line in fm_lines:
        mm = re.match(r"([a-z_]+):", line)
        if mm:
            keys.add(mm.group(1))
    return keys


def main():
    changed, skipped = [], 0
    for path in sorted(ROOT.rglob("*.md")):
        rel = path.relative_to(ROOT).as_posix()
        parts = rel.split("/")
        if parts[0] in SKIP_DIRS or path.name in SKIP_NAMES or parts[0].startswith("."):
            skipped += 1
            continue

        text = path.read_text(encoding="utf-8")
        fm_lines, body = split_frontmatter(text)
        wanted = defaults_for(rel)

        alvo = REQUIRED + RECOMMENDED
        if fm_lines is None:
            missing = alvo
            new_fm = [f"{k}: {wanted[k]}" for k in alvo]
            body = text
        else:
            have = present_keys(fm_lines)
            missing = [k for k in alvo if k not in have]
            if not missing:
                continue
            # Campo obrigatório entra no topo; o que já existia é preservado na ordem.
            new_fm = [f"{k}: {wanted[k]}" for k in missing] + fm_lines

        changed.append((rel, missing))
        if APPLY:
            path.write_text("---\n" + "\n".join(new_fm) + "\n---\n" + body.lstrip("\n"),
                            encoding="utf-8")

    verbo = "corrigidos" if APPLY else "seriam corrigidos"
    print(f"{len(changed)} arquivos {verbo} ({skipped} pulados por exceção)\n")
    for rel, missing in changed[:40]:
        print(f"  {rel}\n      + {', '.join(missing)}")
    if len(changed) > 40:
        print(f"  ... e mais {len(changed) - 40}")
    if not APPLY and changed:
        print("\nDry-run. Para gravar: python3 scripts/fix-frontmatter.py --apply")


if __name__ == "__main__":
    main()
