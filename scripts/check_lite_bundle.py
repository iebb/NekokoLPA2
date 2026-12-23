#!/usr/bin/env python3
"""Fail when a lite Android bundle still carries Wi-Fi calling or eSIM transfers."""
import sys
from zipfile import ZipFile

NATIVE = ("libgojni.so",)
# UTF-8 as the manifest's protobuf stores it, and DEX and AOT snapshot strings.
MANIFEST = (b"android.permission.RECORD_AUDIO",)
DEX = (b"Lproletarius/vowifi/",)
DART = (b"proletarius/vowifi", b"client-Primary-ODSA")


def problems(path):
    with ZipFile(path) as bundle:
        for name in bundle.namelist():
            if name.endswith(NATIVE):
                yield name
                continue
            if name.endswith("AndroidManifest.xml"):
                marks = MANIFEST
            elif name.endswith(".dex"):
                marks = DEX
            elif name.endswith("/libapp.so"):
                marks = DART
            else:
                continue
            data = bundle.read(name)
            for mark in marks:
                if mark in data:
                    yield f"{name}: {mark.decode()}"


if __name__ == "__main__":
    found = list(problems(sys.argv[1]))
    if found:
        sys.exit("Not a lite bundle:\n  " + "\n  ".join(found))
    print(f"Verified that {sys.argv[1]} has no Wi-Fi calling or eSIM transfers")
