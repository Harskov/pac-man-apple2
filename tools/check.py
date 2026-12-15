#!/usr/bin/env python3
"""check.py — the rebuilt disk against your original, sector for sector (run by configure.py; needs tools/a2build.py, a2disk.py and
a52asm.py).

    python3 tools/check.py

Compares build/<name>.dsk with the sectors of your disk under orig/ and writes build/check.json: `ok` when the 143,360 bytes are
identical, one row per function and data block of config/apple2-ca65/layout.json and one for the sectors outside the program, and
`first_diff`, the first that differs. Exit 0 identical, 1 different or missing.
"""
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))
import a2build as ab  # noqa: E402


def main():
    layout = ab.read_layout(ROOT)
    built = ROOT / "build" / ab.artifact_name(layout["original"])
    out = {"ok": False, "criterion": "bytes", "first_diff": None, "units": []}
    if not built.is_file():
        out["reason"] = f"missing: {built.relative_to(ROOT)}"
    else:
        try:
            out.update(ab.compare(ROOT, layout, built.read_bytes()))
        except ab.BuildError as e:
            out["reason"] = str(e)
    (ROOT / "build").mkdir(exist_ok=True)
    (ROOT / "build" / "check.json").write_text(json.dumps(out, indent=1) + "\n", encoding="utf-8")
    bad = sum(1 for u in out["units"] if not u["ok"])
    print(f"check: {'OK' if out['ok'] else 'FAILED'} ({len(out['units']) - bad}/{len(out['units'])} functions and blocks identical)"
          + (f"; first difference: {out['first_diff']}" if out["first_diff"] else "") + (f"; {out['reason']}" if out.get("reason") else ""))
    return 0 if out["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())
