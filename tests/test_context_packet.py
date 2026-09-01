import importlib.util
import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[1]
SPEC = importlib.util.spec_from_file_location("context_packet", ROOT / "scripts" / "context-packet.py")
assert SPEC and SPEC.loader
context_packet = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(context_packet)


class ContextPacketTests(unittest.TestCase):
    def test_cross_repo_lesson_respects_project_stack(self):
        packet = context_packet.build_packet("meudinheiro-v2", "teste", ROOT)

        self.assertIn("[[ai-preview-then-apply-gate]]", packet)
        self.assertNotIn("[[django-unique-soft-delete-base-manager]]", packet)
        self.assertNotIn("[[celery-result-backend-memory-url]]", packet)

    def test_generic_cross_repo_lesson_remains_available(self):
        lesson = {"tags": "[lesson, docker]", "keywords": "[porta, conflito]"}

        included = context_packet.include_lesson(
            "cross-repo", lesson, "meudinheiro-v2", False, {"javascript"}
        )

        self.assertTrue(included)

    def test_mailerweb_scope_is_kept_for_mailerweb_project(self):
        self.assertTrue(
            context_packet.include_lesson("mailerweb", {}, "mailerweb-panel-v2", True, {"python"})
        )


if __name__ == "__main__":
    unittest.main()
