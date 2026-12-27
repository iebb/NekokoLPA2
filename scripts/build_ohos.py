#!/usr/bin/env python3
"""Build an unsigned HarmonyOS release without changing the regular Flutter workspace."""

import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import zipfile

import yaml

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "build" / "ohos"


def stage(app: Path) -> None:
    # The OHOS fork registers plugins from the resolved dependency graph. The
    # upstream package_info_plus_ohos SDK bound conflicts with stock Flutter.
    spec = yaml.safe_load((ROOT / "pubspec.yaml").read_text())
    spec["dependencies"].update({
        "app_links_ohos": "0.2.0",
        "package_info_plus_ohos": "0.0.7",
        "path_provider_ohos": "2.2.1",
        "shared_preferences_ohos": "2.2.0",
        "url_launcher_ohos": "6.3.0",
    })
    spec.setdefault("dependency_overrides", {}).update({
        "package_info_plus_ohos": "0.0.7",
        "proletarius_vowifi": {"path": "local_packages/lite/proletarius_vowifi"},
        "sqflite": {
            "git": {
                "url": "https://gitcode.com/openharmony-sig/flutter_sqflite.git",
                "path": "sqflite",
                "ref": "a2d031adaceff59c98483b3cb2fefacb2bcf8918",
            },
        },
        # Use the hosted implementation shared with sqflite_common_ffi.
        "sqflite_common": "2.5.6+1",
    })
    app.mkdir()
    (app / "pubspec.yaml").write_text(yaml.safe_dump(spec, sort_keys=False))
    for name in ("pubspec.lock", "l10n.yaml"):
        shutil.copyfile(ROOT / name, app / name)
    ignore = shutil.ignore_patterns(
        ".git", ".dart_tool", ".hvigor", "build", "node_modules", "oh_modules",
        "local.properties", "Frameworks", "*.har", "*.so", "*.p12", "*.p7b",
    )
    for name in ("assets", "data", "l10n", "lib", "local_packages", "rust_builder", "ohos"):
        shutil.copytree(ROOT / name, app / name, ignore=ignore)

    # Use the standard NekokoLPA edition even in a checkout prepared for
    # another platform's flavor. Keep all changes inside the staged copy.
    assets = app / "assets"
    (assets / "flavor.json").write_text(json.dumps({"flavor": "std"}))
    (assets / "variant_tabs.yaml").write_text("variants: {}\n")
    if (assets / "logo-std.png").is_file():
        shutil.copyfile(assets / "logo-std.png", assets / "logo.png")

    manifest = app / "ohos/AppScope/app.json5"
    config = json.loads(manifest.read_text())
    version, build = spec["version"].split("+")
    config["app"].update(versionName=version, versionCode=int(build))
    manifest.write_text(json.dumps(config, indent=2))


def build_hap(app: Path) -> None:
    subprocess.run(["flutter", "pub", "get"], cwd=app, check=True)
    subprocess.run([
        "flutter", "build", "hap", "--target-platform", "ohos-arm64",
        "--release", "--no-codesign", "--no-pub", "--dart-define=LITE_BUILD=true",
    ], cwd=app, check=True)
    hap = app / "ohos/entry/build/default/outputs/default/entry-default-unsigned.hap"
    with zipfile.ZipFile(hap) as archive:
        manifest = json.loads(archive.read("module.json"))["app"]
        if manifest.get("debug") or manifest["bundleName"] != "ee.nekoko.nlpa2":
            raise RuntimeError("Unexpected HarmonyOS app manifest")
        for name in ("libapp.so", "libflutter.so"):
            if not archive.getinfo("libs/arm64-v8a/" + name).file_size:
                raise RuntimeError(f"Empty {name}")
        if b"ee.nekoko.omapi_plugin" not in archive.read("ets/modules.abc"):
            raise RuntimeError("OMAPI plugin missing from HAP")
    output = OUTPUT / hap.name
    shutil.copyfile(hap, output)
    print(f"Unsigned HarmonyOS release at {output}")


if __name__ == "__main__":
    OUTPUT.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=OUTPUT) as directory:
        project = Path(directory) / "NekokoLPA"
        stage(project)
        build_hap(project)
