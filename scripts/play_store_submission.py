import google.auth
from googleapiclient.discovery import build
from googleapiclient.errors import HttpError
from googleapiclient.http import MediaFileUpload
import argparse
import os
import re

TRACK = os.environ.get("GOOGLE_PLAY_TRACK", "production")
SERVICE_ACCOUNT_FILE = os.environ.get(
    "GOOGLE_PLAY_SERVICE_ACCOUNT_FILE",
    "store/.creds/google-play-service-account.json",
)
VALIDATE_ONLY = os.environ.get("GOOGLE_PLAY_VALIDATE_ONLY", "").lower() in {
    "1",
    "true",
    "yes",
}

def create_service():
    credentials, _ = google.auth.load_credentials_from_file(
        SERVICE_ACCOUNT_FILE, scopes=['https://www.googleapis.com/auth/androidpublisher'])
    return build('androidpublisher', 'v3', credentials=credentials)

def upload_aab(package_name, aab_file_path, *, service, keep_review=False):
    # Step 1: Create a new edit session
    edit_request = service.edits().insert(body={}, packageName=package_name)
    edit = edit_request.execute()
    edit_id = edit['id']
    print(f"Edit session created: {edit_id}")

    # Step 2: Upload the .aab file
    aab_upload_request = service.edits().bundles().upload(
        editId=edit_id,
        packageName=package_name,
        media_body=MediaFileUpload(aab_file_path, mimetype="application/octet-stream")
    )
    try:
        aab_response = aab_upload_request.execute()
    except HttpError as e:
        if _is_duplicate_version_code_error(e):
            print(
                "AAB upload skipped: Google Play already has this version code."
            )
            return
        raise
    print(f"AAB uploaded: Version Code {aab_response['versionCode']}")

    # Step 3: Assign release to a track
    def assign(status):
        service.edits().tracks().update(
            editId=edit_id,
            packageName=package_name,
            track=TRACK,
            body={
                "releases": [
                    {
                        "name": aab_response['versionCode'],
                        "versionCodes": [str(aab_response['versionCode'])],
                        "status": status
                    }
                ]
            }
        ).execute()
        print(f"Track '{TRACK}' updated: {status} release.")

    # Step 4: Validate or commit the edit. Unless told otherwise, Google cancels
    # a review in progress and starts over with this release.
    commit_options = (
        {"changesInReviewBehavior": "ERROR_IF_IN_REVIEW"} if keep_review else {}
    )

    def commit():
        return service.edits().commit(
            editId=edit_id, packageName=package_name, **commit_options
        ).execute()

    def finish():
        if VALIDATE_ONLY:
            response = service.edits().validate(editId=edit_id, packageName=package_name).execute()
            print(f"Edit validated: {response}")
            return
        try:
            response = commit()
        except Exception as e:
            if isinstance(e, HttpError) and (
                _is_draft_app_error(e) or _is_in_review_error(e)
            ):
                raise
            response = commit()
        print(f"Edit committed: {response}")

    assign("completed")
    try:
        finish()
    except HttpError as e:
        if not _is_draft_app_error(e):
            raise
        assign("draft")
        finish()
        print(
            f"::warning::{package_name} has not been published on Google Play yet, "
            f"so this is a draft release. Send it for review in Play Console."
        )

def _is_draft_app_error(error):
    """An app that was never published takes only draft releases."""
    content = error.content.decode("utf-8", errors="replace")
    return error.resp.status == 400 and "on draft app" in content

def _is_in_review_error(error):
    """Only a commit that keeps the review in progress is refused this way."""
    content = error.content.decode("utf-8", errors="replace")
    return error.resp.status == 400 and "CHANGES_ALREADY_IN_REVIEW" in content

def _is_duplicate_version_code_error(error):
    content = error.content.decode("utf-8", errors="replace")
    return (
        error.resp.status == 403
        and re.search(r"Version code \d+ has already been used", content)
        is not None
    )

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--target",
        action="append",
        default=[],
        help="Upload target in the form package_name=/path/to/file.aab",
    )
    parser.add_argument(
        "--skip-missing",
        action="append",
        default=[],
        metavar="PACKAGE",
        help="Skip this package while it does not exist on Google Play",
    )
    parser.add_argument(
        "--keep-review",
        action="append",
        default=[],
        metavar="PACKAGE",
        help="Skip this package while Google is reviewing it, instead of "
        "cancelling that review",
    )
    args = parser.parse_args()

    targets = []
    if args.target:
        for target in args.target:
            if "=" not in target:
                raise SystemExit(f"Invalid --target value: {target}")
            package_name, aab_file_path = target.split("=", 1)
            targets.append((package_name, aab_file_path))
    else:
        targets = [
            ("ee.nekoko.nlpa", "./outputs/bundle/app-store-release.aab"),
            ("ee.nekoko.nlpa.flavor1", "./outputs/bundle/app-flavor1-release.aab"),
        ]

    service = create_service()
    for package_name, aab_file_path in targets:
        try:
            upload_aab(
                package_name,
                aab_file_path,
                service=service,
                keep_review=package_name in args.keep_review,
            )
        except HttpError as e:
            if _is_in_review_error(e):
                print(
                    f"::warning::Google is still reviewing {package_name}, so this "
                    f"release was not submitted. Once the review is over, run this "
                    f"again for {aab_file_path}."
                )
                continue
            if e.resp.status != 404 or package_name not in args.skip_missing:
                raise
            print(
                f"::warning::{package_name} is not on Google Play yet. Create it in "
                f"Play Console, then run this again for {aab_file_path}."
            )
