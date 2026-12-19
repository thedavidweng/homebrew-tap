import os
import pathlib
import re
import subprocess
import tempfile
import textwrap
import unittest


WORKFLOW = pathlib.Path(__file__).resolve().parents[1] / ".github/workflows/dependabot-automerge.yml"
GH_MOCK = """#!/usr/bin/env bash
set -eu
[ "$1" = pr ] || exit 90
printf '%s\\n' "$2" >> "$TRACE"
case "$2" in
  view)  printf '%s\\n' "$REVIEW_DECISION"; exit "$LOOKUP_EXIT" ;;
  review) exit "$REVIEW_EXIT" ;;
  merge)  exit 0 ;;
  *)      exit 91 ;;
esac
"""


class DependabotReviewTests(unittest.TestCase):
    def run_gate(self, decision, lookup_exit=0, review_exit=0):
        content = WORKFLOW.read_text()
        run_blocks = re.findall(r"(?m)^        run: \|\n((?:^          .*?\n|^\n)+)", content)
        self.assertEqual(len(run_blocks), 1)
        gate = textwrap.dedent(run_blocks[0])
        with tempfile.TemporaryDirectory() as tmp:
            root = pathlib.Path(tmp)
            gh = root / "gh"
            trace = root / "trace"
            gh.write_text(GH_MOCK)
            gh.chmod(0o755)
            run = subprocess.run(
                ["bash", "-c", gate],
                env={
                    "PATH": f"{tmp}{os.pathsep}{os.environ['PATH']}",
                    "TRACE": str(trace),
                    "PR_URL": "https://example.invalid/pull/1",
                    "DEP_NAMES": "actions/checkout",
                    "PKG_ECOSYSTEM": "github-actions",
                    "UPDATE_TYPE": "version-update:semver-patch",
                    "DEP_TYPE": "direct:production",
                    "ALERT_STATE": "",
                    "REVIEW_DECISION": decision,
                    "LOOKUP_EXIT": str(lookup_exit),
                    "REVIEW_EXIT": str(review_exit),
                },
                capture_output=True,
                text=True,
                timeout=5,
            )
            return run.returncode, trace.read_text().splitlines()

    def test_failed_lookup_never_starts_writes(self):
        self.assertEqual(self.run_gate("REVIEW_REQUIRED", lookup_exit=42), (42, ["view"]))

    def test_missing_and_unexpected_lookup_results_never_start_writes(self):
        for decision in ("", "unknown", "APPROVED extra"):
            with self.subTest(decision=decision):
                result, calls = self.run_gate(decision)
                self.assertNotEqual(result, 0)
                self.assertEqual(calls, ["view"])

    def test_exact_review_required_preserves_approval_sequence(self):
        self.assertEqual(self.run_gate("REVIEW_REQUIRED"), (0, ["view", "review", "merge"]))

    def test_other_known_review_states_do_not_approve(self):
        for decision in ("APPROVED", "CHANGES_REQUESTED", "NO_REVIEW_DECISION"):
            with self.subTest(decision=decision):
                self.assertEqual(self.run_gate(decision), (0, ["view", "merge"]))

    def test_failed_approval_never_reaches_auto_merge(self):
        self.assertEqual(self.run_gate("REVIEW_REQUIRED", review_exit=43), (43, ["view", "review"]))
