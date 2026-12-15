#!/usr/bin/env python3
"""a2build.py — the Apple II pack's composition: the disk image assembled from src/ and the user's own disk.

    python3 a2build.py [--root DIR] [--out FILE] [--json]

Reads config/apple2-ca65/layout.json (the inventory writes it: the disk's program, its segments — which bytes of the file run at
which address — and every code unit and data block in the file's order, tiling it). The user's disk image under orig/ is read by
a2disk.py, its program's bytes written to build/program.bin, and build/main.s composed, one assembly file in ca65's syntax: the
platform header (include/apple2.inc), the RAM names (include/ram.inc), an `.org` where each segment begins, then each region in
order — a unit file's text (src/<unit>.s), where a `; @reference <fn>` line stands for a function not yet written and becomes its
label and an `.incbin` of its bytes; a data block's source (src/data/<name>.s) or its label and an `.incbin` — and an `.assert`
that every function and block sits at its address. a52asm.py (the 6502 assembler this pack shares with the Atari 5200 pack)
assembles it, and the result goes back into the program's sectors: build/<name>.dsk, the 143,360 bytes of the disk in DOS 3.3
order, whose other sectors are the user's. A unit file the layout names but the tree lacks is all reference lines. Writes build/
only. Exit 0 built, 1 the assembly failed (file:line: text), 2 no layout, no original or a disk that does not read. The same file
is the public tree's tools/a2build.py.
"""
import argparse
import hashlib
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
if not (HERE / "a52asm.py").is_file():
    sys.path.append(str(HERE.parents[1] / "atari5200-ca65" / "scripts"))
import a2disk  # noqa: E402
import a52asm as asm  # noqa: E402

LAYOUT = Path("config") / "apple2-ca65" / "layout.json"
REFERENCE = re.compile(r"^;\s*@reference\s+(\S+)\s*$")
PROGRAM_BIN = "program.bin"
ENDINGS = (".woz", ".dsk", ".do", ".po", ".nib", ".2mg")


class BuildError(Exception):
    pass


def hexa(v):
    return f"${v:04X}"


def read_layout(root):
    p = Path(root) / LAYOUT
    if not p.is_file():
        raise BuildError(f"no {LAYOUT} (the inventory writes it)")
    return json.loads(p.read_text(encoding="utf-8"))


def artifact_name(original):
    return Path(original).stem + ".dsk"


def functions(layout):
    """{name: (addr, size)} of every function in the layout."""
    return {f["name"]: (f["addr"], f["size"]) for r in layout["regions"] if r["kind"] == "code" for f in r["functions"]}


def labels(layout):
    """{name: addr} of every function and data block."""
    out = {n: a for n, (a, _s) in functions(layout).items()}
    out.update({r["name"]: r["start"] for r in layout["regions"] if r["kind"] == "data"})
    return out


def offset_of(layout, region, addr):
    """Where in the program's file the byte that runs at addr is."""
    s = layout["segments"][region["segment"]]
    return addr - s["address"] + s["offset"]


def find_original(root, layout):
    """The user's disk under orig/: the file the layout names, else the same name with another disk image's ending, or None."""
    p = Path(root) / "orig" / layout["original"]
    return next((x for x in [p] + [p.with_suffix(e) for e in ENDINGS] if x.is_file()), None)


def read_original(root, layout):
    """(the user's disk read, the program's bytes in it); BuildError when it is missing, does not read or holds another program."""
    p = find_original(root, layout)
    if p is None:
        raise BuildError(f"no orig/{layout['original']}: put your own copy of the disk there")
    try:
        disk = a2disk.read(p)
        load, data = disk.binary(layout["program"])
    except a2disk.FormatError as e:
        raise BuildError(f"orig/{p.name}: {e}") from None
    if (load, len(data)) != (layout["load"], layout["size"]):
        raise BuildError(f"{layout['program']} is {len(data)} bytes at {hexa(load)} on this disk; the layout has {layout['size']} at {hexa(layout['load'])}")
    return disk, data


def compose(root, layout, program_rel):
    """(the text of build/main.s, {unit or block: 'file'|'reference'}) of the program composed from the tree."""
    root = Path(root)
    parts = ['.setcpu "6502"', '.include "include/apple2.inc"']
    if (root / "include" / "ram.inc").is_file():
        parts.append('.include "include/ram.inc"')
    used, seg = {}, None

    def incbin(name, region, addr, size):
        return [f"{name}:", f'        .incbin "{program_rel}", {hexa(offset_of(layout, region, addr))}, {hexa(size)}']
    for r in layout["regions"]:
        if r["segment"] != seg:
            seg = r["segment"]
            parts.append(f"; ---- segment {seg}: byte {hexa(layout['segments'][seg]['offset'])} of the program\n.org {hexa(layout['segments'][seg]['address'])}")
        f = root / r["file"]
        key = r["unit"] if r["kind"] == "code" else r["name"]
        used[key] = "file" if f.is_file() else "reference"
        if r["kind"] == "data":
            parts += [f.read_bytes().decode("utf-8").rstrip("\n")] if f.is_file() else incbin(r["name"], r, r["start"], r["end"] - r["start"])
            continue
        fns = {x["name"]: x for x in r["functions"]}
        text = f.read_bytes().decode("utf-8") if f.is_file() else "".join(f"; @reference {n}\n" for n in fns)
        parts.append(f"; ---- {key} ({hexa(r['start'])}-{hexa(r['end'] - 1)})")
        for ln in text.splitlines():
            m = REFERENCE.match(ln)
            if not m:
                parts.append(ln)
            elif m.group(1) not in fns:
                raise BuildError(f"{r['file']}: ; @reference {m.group(1)}: no such function in the layout's unit {key}")
            else:
                parts += incbin(m.group(1), r, fns[m.group(1)]["addr"], fns[m.group(1)]["size"])
    parts.append("; ---- every function and block at its address")
    for name, addr in sorted(labels(layout).items(), key=lambda kv: kv[1]):
        parts.append(f'.assert {name} = {hexa(addr)}, error, "{name} is not at {hexa(addr)}"')
    return "\n".join(parts) + "\n", used


def build(root, layout=None, out_dir="build"):
    """(the disk's bytes in DOS order, report) of the tree; BuildError or asm.AsmError on a failure."""
    root = Path(root)
    layout = layout or read_layout(root)
    disk, original = read_original(root, layout)
    d = root / out_dir
    d.mkdir(parents=True, exist_ok=True)
    (d / PROGRAM_BIN).write_bytes(original)
    text, used = compose(root, layout, f"{out_dir}/{PROGRAM_BIN}")
    (d / "main.s").write_text(text, encoding="utf-8")
    data = asm.assemble(d / "main.s", text, include_dirs=[root]).data
    if len(data) != layout["size"]:
        raise BuildError(f"the program assembled to {len(data)} bytes; the original is {layout['size']}")
    return disk.with_binary(layout["program"], layout["load"], data), \
        {"units_built": sum(1 for v in used.values() if v == "file"), "units_reference": len(used), "used": used}


def compare(root, layout, built):
    """({ok, units, first_diff, whole_file}) of a built disk against the user's: one row per function, per data block, and one for
    the sectors the program does not hold. `first_diff.row` is a function's first differing instruction or a block's first byte."""
    disk, want = read_original(root, layout)
    try:
        load, got = a2disk.Disk(built, "x.dsk").binary(layout["program"])
    except a2disk.FormatError:
        load, got = None, b""
    rows, first = [], None

    def first_byte(x, y):
        return next((i for i in range(min(len(x), len(y))) if x[i] != y[i]), min(len(x), len(y)))
    for r in layout["regions"]:
        items = [(f["name"], f["addr"], f["size"], True) for f in r["functions"]] if r["kind"] == "code" else \
            [(f"data:{r['name']}", r["start"], r["end"] - r["start"], False)]
        for name, addr, size, code in items:
            o = offset_of(layout, r, addr)
            x, y = want[o:o + size], got[o:o + size]
            rows.append({"name": name, "ok": x == y, "detail": "identical" if x == y else
                         "differs" if code else f"differs at byte {first_byte(x, y)} of {size}"})
            if x != y and first is None:
                row = first_byte(*(asm.disasm_rows(z, addr) for z in (x, y))) if code else first_byte(x, y)
                first = {"unit": r["unit"] if code else name, "function": name if code else None, "row": row}
    mine = disk.with_binary(layout["program"], layout["load"], got) if load == layout["load"] and len(got) == layout["size"] else None
    rows.append({"name": "disk:other-sectors", "ok": mine == built, "detail": "identical" if mine == built else "differs"})
    if mine != built and first is None:
        first = {"unit": "disk:other-sectors", "function": None, "row": first_byte(disk.image, built)}
    same = built == disk.image
    return {"ok": same, "first_diff": None if same else first, "units": rows,
            "whole_file": {"original_size": len(disk.image), "original_sha256": hashlib.sha256(disk.image).hexdigest(), "artifact_size": len(built),
                           "artifact_sha256": hashlib.sha256(built).hexdigest(), "bytes_equal": same,
                           "note": "the 143,360 bytes of the disk's sectors in DOS 3.3 order, read from the user's image"}}


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0], formatter_class=argparse.RawDescriptionHelpFormatter, epilog=__doc__)
    ap.add_argument("--root", default=".")
    ap.add_argument("--out")
    ap.add_argument("--json", action="store_true")
    a = ap.parse_args()
    root = Path(a.root).resolve()
    try:
        layout = read_layout(root)
        data, rep = build(root, layout)
    except BuildError as e:
        print(f"build: {e}")
        return 2
    except (asm.AsmError, a2disk.FormatError) as e:
        print(f"build FAILED: {e}")
        if a.json:
            print(json.dumps({"ok": False, "error": str(e)}))
        return 1
    out = Path(a.out) if a.out else root / "build" / artifact_name(layout["original"])
    out.write_bytes(data)
    print(f"build: {rep['units_built']} of {rep['units_reference']} regions from source -> {out.name} (sha256 {hashlib.sha256(data).hexdigest()[:16]})")
    if a.json:
        print(json.dumps({"ok": True, "artifact": str(out), **{k: v for k, v in rep.items() if k != "used"}}))
    return 0


if __name__ == "__main__":
    sys.exit(main())
