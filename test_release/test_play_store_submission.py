import contextlib
import importlib.util
import io
import sys
import types
import unittest
from pathlib import Path
from unittest import mock

SCRIPT = Path(__file__).resolve().parents[1] / "scripts/play_store_submission.py"


class HttpError(Exception):
    def __init__(self, status, content):
        super().__init__(content)
        self.resp = types.SimpleNamespace(status=status)
        self.content = content.encode()


def load_script():
    """Load the script with stand-ins for the Google client libraries."""
    names = ["google", "google.auth", "googleapiclient", "googleapiclient.discovery",
             "googleapiclient.errors", "googleapiclient.http"]
    modules = {name: types.ModuleType(name) for name in names}
    modules["google"].auth = modules["google.auth"]
    modules["googleapiclient.discovery"].build = None
    modules["googleapiclient.errors"].HttpError = HttpError
    modules["googleapiclient.http"].MediaFileUpload = lambda path, mimetype: path
    spec = importlib.util.spec_from_file_location("play_store_submission", SCRIPT)
    module = importlib.util.module_from_spec(spec)
    with mock.patch.dict(sys.modules, modules):
        spec.loader.exec_module(module)
    return module


class Play:
    """Records the calls of one edit and fails its commits as told."""

    def __init__(self, commit_errors):
        self.commit_errors = list(commit_errors)
        self.statuses = []
        self.commits = 0

    def edits(self):
        return self

    bundles = tracks = edits

    def _request(self, run):
        return types.SimpleNamespace(execute=run)

    def insert(self, **_):
        return self._request(lambda: {"id": "1"})

    def upload(self, **_):
        return self._request(lambda: {"versionCode": 614})

    def update(self, body, **_):
        return self._request(lambda: self.statuses.append(body["releases"][0]["status"]))

    def commit(self, **_):
        def run():
            self.commits += 1
            if self.commit_errors:
                error = self.commit_errors.pop(0)
                if error is not None:
                    raise error
            return {"id": "1"}
        return self._request(run)


class PlayStoreSubmissionTest(unittest.TestCase):
    def upload(self, *commit_errors):
        play = Play(commit_errors)
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            load_script().upload_aab("ee.nekoko.lpa", "app.aab", service=play)
        return play, output.getvalue()

    def test_published_app_gets_a_completed_release(self):
        play, output = self.upload()
        self.assertEqual(play.statuses, ["completed"])
        self.assertNotIn("::warning::", output)

    def test_unpublished_app_gets_a_draft_release(self):
        refused = HttpError(400, "Only releases with status draft may be created on draft app.")
        play, output = self.upload(refused)
        self.assertEqual(play.statuses, ["completed", "draft"])
        self.assertEqual(play.commits, 2)
        self.assertIn("::warning::ee.nekoko.lpa", output)

    def test_commit_is_tried_twice(self):
        play, _ = self.upload(HttpError(500, "Internal error"))
        self.assertEqual((play.statuses, play.commits), (["completed"], 2))

    def test_other_refusals_still_fail(self):
        refused = HttpError(400, "Changes cannot be sent for review automatically.")
        with self.assertRaises(HttpError):
            self.upload(refused, refused)


if __name__ == "__main__":
    unittest.main()
