#!/usr/bin/env python3
"""configure.py — the standalone build of this repository: the program reassembled from src/ into the disk, with your own copy, and the check.

    python3 configure.py             prepare, build and check in one go
    python3 configure.py --prepare   check your disk against the SHA-1 in config/apple2-ca65/checksum.sha1 (the file's), or
                                     against the layout's `image_sha1` (its sectors', for a copy in another format)
    python3 configure.py --build     reassemble build/<name>.dsk from src/ and include/, write build/build.json
    python3 configure.py --check     run tools/check.py

Needs Python 3.8 or newer and nothing else: tools/a52asm.py assembles the 6502 source (ca65's syntax) with the standard
library, tools/a2disk.py reads the disk image, and tools/a2build.py composes the program from config/apple2-ca65/layout.json. Put your own copy of the disk at
orig/<file> (a copy in another format keeps its own ending: orig/<name>.dsk): a function not yet written (a `; @reference <name>` line) and a data block with no source take their bytes from
it. Nothing of the game but its code is in this repository. The source is in ca65's syntax (cc65 2.19).
"""
import argparse
import hashlib
import json
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE / "tools"))
import a2build as ab  # noqa: E402
import a2disk  # noqa: E402

CONF = HERE / "config" / "apple2-ca65"


def original():
    line = (CONF / "checksum.sha1").read_text(encoding="utf-8").split("\n")[0].rstrip("\r").split(None, 1)
    return line[0].lower(), HERE / line[1]


def prepare():
    want, path = original()
    layout = ab.read_layout(HERE)
    found = ab.find_original(HERE, layout)
    if found is None:
        print(f"put your own copy of the disk at {path.relative_to(HERE)} (its SHA-1 is {want}), or a copy in another format beside that "
              f"name with its own ending ({', '.join(ab.ENDINGS)})")
        return 1
    if hashlib.sha1(found.read_bytes()).hexdigest() == want:
        print(f"{found.relative_to(HERE)}: SHA-1 ok")
        return 0
    try:
        got = hashlib.sha1(a2disk.read(found).image).hexdigest()
    except a2disk.FormatError as e:
        print(f"{found.relative_to(HERE)} is not the file this repository is built from (SHA-1 {want}) and does not read: {e}")
        return 1
    if got != layout["image_sha1"]:
        print(f"{found.relative_to(HERE)} holds other sectors (SHA-1 {got}) than the disk this repository is built from ({layout['image_sha1']})")
        return 1
    print(f"{found.relative_to(HERE)}: another copy of the same disk, its sectors' SHA-1 ok")
    return 0


def build():
    layout = ab.read_layout(HERE)
    try:
        data, rep = ab.build(HERE, layout)
    except (ab.BuildError, ab.asm.AsmError, a2disk.FormatError) as e:
        print(f"build FAILED: {e}")
        return 1
    art = f"build/{ab.artifact_name(layout['original'])}"
    (HERE / art).write_bytes(data)
    (HERE / "build" / "build.json").write_text(json.dumps({"artifact": art, "regions_from_source": rep["units_built"], "regions": rep["units_reference"],
                                                           "sha256": hashlib.sha256(data).hexdigest()}, indent=1) + "\n", encoding="utf-8")
    print(f"build: {rep['units_built']} of {rep['units_reference']} regions from source -> {art}")
    return 0


def check():
    return subprocess.run([sys.executable, str(HERE / "tools" / "check.py")]).returncode


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0], formatter_class=argparse.RawDescriptionHelpFormatter, epilog=__doc__)
    ap.add_argument("--prepare", action="store_true")
    ap.add_argument("--build", action="store_true")
    ap.add_argument("--check", action="store_true")
    a = ap.parse_args()
    steps = [s for s, on in (("prepare", a.prepare), ("build", a.build), ("check", a.check)) if on] or ["prepare", "build", "check"]
    for s in steps:
        rc = {"prepare": prepare, "build": build, "check": check}[s]()
        if rc:
            return rc
    return 0


if __name__ == "__main__":
    sys.exit(main())
