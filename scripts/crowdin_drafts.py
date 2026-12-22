#!/usr/bin/env python3
"""
Upload draft translations to Crowdin without overwriting anyone's work.

    python3 scripts/crowdin_drafts.py [--dry-run]

Reads l10n/drafts/<locale>.json, where <locale> is the suffix of the ARB file:

    {"key": {"source": "English text", "text": "translation",
             "replaces": "outdated translation"}}

A draft is uploaded only when Crowdin's English still equals `source`, and the
string is untranslated there or its translation still equals `replaces`.
Everything else is left alone, so running it twice is safe.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
import time
from collections import Counter
from concurrent.futures import ThreadPoolExecutor

from crowdin_sync import (
    APP_DIR,
    FILE_ID,
    MANAGED_FILES,
    PROJECT_ID,
    CrowdinError,
    crowdin_request,
    ensure_project_target_languages,
    get_crowdin_token,
)

DRAFTS_DIR = APP_DIR / "l10n" / "drafts"
PAGE = 500
WORKERS = 8


def request(token: str, path: str, **kwargs) -> dict:
    for attempt in range(6):
        try:
            return crowdin_request(token, path, **kwargs)
        except CrowdinError as exc:
            if attempt == 5 or not re.search(r": (429|5\d\d) ", str(exc)):
                raise
            time.sleep(2**attempt)
    raise AssertionError("unreachable")


def fetch_all(token: str, path: str) -> list[dict]:
    rows: list[dict] = []
    while True:
        page = request(
            token, f"{path}?fileId={FILE_ID}&limit={PAGE}&offset={len(rows)}"
        )["data"]
        rows.extend(row["data"] for row in page)
        if len(page) < PAGE:
            return rows


def decide(entry: dict, string: dict | None, current: str | None) -> str:
    if string is None:
        return "not in Crowdin"
    if string["text"] != entry["source"]:
        return "English differs"
    if current == entry["text"]:
        return "already there"
    if current is None or current in (entry["source"], entry.get("replaces")):
        return "upload"
    return "kept existing translation"


def main() -> int:
    parser = argparse.ArgumentParser(description="Upload draft translations.")
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()

    languages = {
        path.stem.removeprefix("app_"): language
        for language, path in MANAGED_FILES.items()
    }
    drafts = sorted(DRAFTS_DIR.glob("*.json"))
    if not drafts:
        print("Crowdin drafts: nothing to upload.")
        return 0

    token = get_crowdin_token()
    if not args.dry_run:
        # The first drafts for a language can arrive before Crowdin targets it.
        ensure_project_target_languages(token)
    strings = {
        row["identifier"]: row
        for row in fetch_all(token, f"/projects/{PROJECT_ID}/strings")
    }
    failures = 0
    for path in drafts:
        language = languages[path.stem]
        entries = json.loads(path.read_text(encoding="utf-8"))
        existing = {
            row["stringId"]: row.get("text")
            for row in fetch_all(
                token, f"/projects/{PROJECT_ID}/languages/{language}/translations"
            )
        }
        counts: Counter[str] = Counter()
        uploads = []
        for key, entry in entries.items():
            string = strings.get(key)
            verdict = decide(entry, string, string and existing.get(string["id"]))
            counts[verdict] += 1
            if verdict == "upload":
                uploads.append((key, string["id"], entry["text"]))
            elif verdict in ("not in Crowdin", "English differs"):
                print(f"  {language}: {key}: {verdict}", file=sys.stderr)
        failures += counts["not in Crowdin"]

        def add(item: tuple[str, int, str]) -> str | None:
            key, string_id, text = item
            try:
                request(
                    token,
                    f"/projects/{PROJECT_ID}/translations",
                    method="POST",
                    json_body={
                        "stringId": string_id,
                        "languageId": language,
                        "text": text,
                    },
                )
            except CrowdinError as exc:
                return f"  {language}: {key}: {exc}"
            return None

        if not args.dry_run:
            with ThreadPoolExecutor(WORKERS) as pool:
                errors = [error for error in pool.map(add, uploads) if error]
            failures += len(errors)
            for error in errors:
                print(error, file=sys.stderr)
        print(f"Crowdin drafts: {language}: {dict(counts)}")

    if failures:
        print(f"error: {failures} draft(s) could not be uploaded.", file=sys.stderr)
    return 1 if failures else 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except CrowdinError as exc:
        print(f"error: {exc}", file=sys.stderr)
        raise SystemExit(1)
