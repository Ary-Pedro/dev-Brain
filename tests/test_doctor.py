import pathlib
import sys
import tempfile
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
import doctor


class ParseFrontmatterTests(unittest.TestCase):
    def test_parses_crlf_and_hyphenated_key(self):
        fm = doctor.parse_fm("---\r\ntype: note\r\nbanner-y: 50\r\n---\r\n# Nota")
        self.assertEqual(fm["type"], "note")
        self.assertEqual(fm["banner-y"], "50")

    def test_returns_none_without_frontmatter(self):
        self.assertIsNone(doctor.parse_fm("# Nota"))


class ScopeTests(unittest.TestCase):
    def test_external_mirror_is_exception(self):
        self.assertEqual(doctor.is_exception("codex-mirror/skills/x/SKILL.md"), "espelho externo")

    def test_daily_and_lesson_use_legacy_profiles(self):
        self.assertEqual(doctor.validation_profile("daily/2026-09-01.md"), "daily-legado")
        self.assertEqual(doctor.validation_profile("know/lessons/exemplo.md"), "lesson-legada")

    def test_canonical_note_is_not_exception(self):
        self.assertIsNone(doctor.is_exception("know/testing.md"))
        self.assertEqual(doctor.validation_profile("know/testing.md"), "canonico")


class ValidationTests(unittest.TestCase):
    def test_legacy_missing_fields_warns_not_errors(self):
        errors, warnings = [], []
        doctor.validate_frontmatter(
            "daily/2026-09-01.md",
            "",
            {"date": "2026-09-01", "tags": "[daily]"},
            errors,
            warnings,
        )
        self.assertEqual(errors, [])
        self.assertTrue(any("schema reduzido" in warning for warning in warnings))

    def test_canonical_missing_fields_is_error(self):
        errors, warnings = [], []
        doctor.validate_frontmatter("know/x.md", "", {"type": "note"}, errors, warnings)
        self.assertTrue(errors)

    def test_group_by_root_ignores_slashes_inside_warning_message(self):
        grouped = doctor.group_by_root(
            ["Home.md: wikilink possivelmente quebrado [[assets/banners/home.svg]]"]
        )
        self.assertEqual(grouped, {"Home.md": 1})

    def test_base_and_image_files_are_resolvable_wikilinks(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = pathlib.Path(tmp)
            note = root / "Home.md"
            note.write_text("# Home", encoding="utf-8")
            (root / "dashboards").mkdir()
            (root / "dashboards" / "projects.base").write_text("views: []", encoding="utf-8")
            (root / "assets").mkdir()
            (root / "assets" / "home.svg").write_text("<svg/>", encoding="utf-8")
            cache = {note: ("Home.md", "# Home", None)}

            resolvable = doctor.build_resolvable(root, cache)
            warnings = []
            doctor.validate_links(
                "Home.md",
                "[[dashboards/projects.base]] [[assets/home.svg]]",
                resolvable,
                warnings,
            )

            self.assertEqual(warnings, [])

    def test_inline_code_is_ignored_when_validating_wikilinks(self):
        warnings = []

        doctor.validate_links("note.md", "arquivo `~/.cache/[[uuid]].jsonl`", set(), warnings)

        self.assertEqual(warnings, [])

    def test_digest_policy_supports_none_and_shared_slug(self):
        self.assertIsNone(doctor.digest_slug("wiks", {"graph_policy": "none"}))
        self.assertEqual(
            doctor.digest_slug(
                "theds-panel",
                {"graph_policy": "shared", "graph_slug": "mailerweb-panel-v2"},
            ),
            "mailerweb-panel-v2",
        )
        self.assertEqual(doctor.digest_slug("prontuario", {}), "prontuario")

    def test_legacy_warning_summary_keeps_profile_counts(self):
        summary = doctor.group_legacy_warnings(
            [
                "daily/2026-09-01.md: daily-legado usa schema reduzido; faltam type",
                "know/lessons/x.md: lesson-legada sem frontmatter; preservado como histórico",
                "Home.md: outro warning",
            ]
        )
        self.assertEqual(summary, {"dailies legadas": 1, "lessons legadas": 1})


if __name__ == "__main__":
    unittest.main()
