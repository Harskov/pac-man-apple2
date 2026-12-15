#!/usr/bin/env python3
"""a2disk.py — the Apple II pack's reading of a 5.25-inch floppy image: the sectors, the DOS 3.3 catalog, the files, and the
program the disk starts.

    python3 a2disk.py identify FILE [--json]             the facts an intake's fingerprint takes (no repository, nothing written)
    python3 a2disk.py catalog FILE                       the files, the greeting program, the disk's own DOS command words
    python3 a2disk.py sectors FILE --out IMAGE.dsk       the 143,360 bytes in DOS 3.3 sector order
    python3 a2disk.py file FILE NAME --out PATH          one file's bytes (a binary program without its 4-byte header)

Reads .woz (versions 1 and 2, each track as the drive's bit stream), .nib (6,656 disk bytes a track), .dsk and .do (sectors in
DOS order), .po (sectors in ProDOS order) and .2mg around any of the last three, and gives every one as the same 35 tracks of 16
sectors of 256 bytes in DOS order. A sector of a bit stream counts only when its address field's checksum and its data field's
checksum hold (6-and-2 encoding, prologues D5 AA 96 and D5 AA AD); a sector that does not read is listed in `missing` and is
zero in the image, and a file that needs one is refused. A disk of 13-sector tracks, a 3.5-inch disk and a disk whose tracks
keep another format (copy protection) are not read: FormatError says which.

DOS 3.3: the volume table of contents is track 17 sector 0; the catalog chain starts at the sector its bytes 1 and 2 name; a
file's sectors are named by its track/sector lists. The boot tracks hold DOS itself, with two facts that start the game: the
greeting program's name (image offset $1975, 30 characters) and the table of command words (offset $1784, 28 words, the last
letter of each with its high bit set). A publisher could change the words (Pac-Man's disk calls BRUN `BN`), so a command in a
BASIC program is recognised by the word this disk holds at that command's place in the table, never by the usual word.
`start_chain` follows the greeting program to the binary program it runs. Standard library only. The same file is the public
tree's tools/a2disk.py. Exit 0 done, 1 an image or a file that does not read, 2 usage.
"""
import argparse
import binascii
import hashlib
import json
import struct
import sys
from pathlib import Path

TRACKS, SECTORS, SIZE = 35, 16, 35 * 16 * 256
NIB_TRACK = 6656
WOZ_MAGIC = b"\xff\x0a\x0d\x0a"
# the physical sector number of an address field -> DOS 3.3's logical sector
DOS_ORDER = (0, 7, 14, 6, 13, 5, 12, 4, 11, 3, 10, 2, 9, 1, 8, 15)
# the n-th 256 bytes of a track in a ProDOS-order image -> DOS 3.3's logical sector
PO_ORDER = (0, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 15)
NIBBLES = bytes.fromhex("96979a9b9d9e9fa6a7abacadaeafb2b3b4b5b6b7b9babbbcbdbebfcbcdcecfd3d6d7d9dadbdcdddedf"
                        "e5e6e7e9eaebecedeeeff2f3f4f5f6f7f9fafbfcfdfeff")
DECODE = {n: i for i, n in enumerate(NIBBLES)}
COMMANDS = ("INIT", "LOAD", "SAVE", "RUN", "CHAIN", "DELETE", "LOCK", "UNLOCK", "CLOSE", "READ", "EXEC", "WRITE", "POSITION", "OPEN",
            "APPEND", "RENAME", "CATALOG", "MON", "NOMON", "PR#", "IN#", "MAXFILES", "FP", "INT", "BSAVE", "BLOAD", "BRUN", "VERIFY")
COMMAND_TABLE, GREETING = 0x1784, 0x1975
TYPES = {0x00: "T", 0x01: "I", 0x02: "A", 0x04: "B", 0x08: "S", 0x10: "R", 0x20: "a", 0x40: "b"}
TYPE_NAMES = {"T": "text", "I": "Integer BASIC", "A": "Applesoft BASIC", "B": "binary", "S": "type S", "R": "relocatable", "a": "type a", "b": "type b"}
TOKENS = ("END FOR NEXT DATA INPUT DEL DIM READ GR TEXT PR# IN# CALL PLOT HLIN VLIN HGR2 HGR HCOLOR= HPLOT DRAW XDRAW HTAB HOME ROT= "
          "SCALE= SHLOAD TRACE NOTRACE NORMAL INVERSE FLASH COLOR= POP VTAB HIMEM: LOMEM: ONERR RESUME RECALL STORE SPEED= LET GOTO RUN "
          "IF RESTORE & GOSUB RETURN REM STOP ON WAIT LOAD SAVE DEF POKE PRINT CONT LIST CLEAR GET NEW TAB( TO FN SPC( THEN AT NOT "
          "STEP + - * / ^ AND OR > = < SGN INT ABS USR FRE SCRN( PDL POS SQR RND LOG EXP COS SIN TAN ATN PEEK LEN STR$ VAL ASC CHR$ "
          "LEFT$ RIGHT$ MID$").split()          # Applesoft's tokens $80 to $EA


class FormatError(Exception):
    pass


# ------------------------------------------------------------------------------------------------- the container

def disk_bytes(stream, bits):
    """The disk bytes of a circular bit stream: a byte begins at a 1 bit, since the drive shifts zeros past. One and a bit
    turns are read, so a sector that crosses the stream's end is whole once."""
    out, cur = bytearray(), 0
    n = min(bits, len(stream) * 8)
    for i in range(n + min(n, 8000)):
        i = i if i < n else i - n
        bit = stream[i >> 3] >> (7 - (i & 7)) & 1
        if cur or bit:
            cur = cur << 1 | bit
            if cur & 0x80:
                out.append(cur)
                cur = 0
    return bytes(out)


def track_sectors(nibs, track):
    """({logical sector: 256 bytes}, what was seen) of one track's disk bytes: every sector whose two checksums hold."""
    got, seen = {}, {"address": 0, "bad": 0, "thirteen": nibs.find(b"\xd5\xaa\xb5") >= 0}
    i = nibs.find(b"\xd5\xaa\x96")
    while i >= 0:
        f = nibs[i + 3:i + 11]
        if len(f) == 8:
            vol, trk, sec, chk = ((f[k] << 1 | 1) & f[k + 1] for k in (0, 2, 4, 6))
            seen["address"] += 1
            j = nibs.find(b"\xd5\xaa\xad", i + 11, i + 80)
            body = nibs[j + 3:j + 3 + 343] if j >= 0 else b""
            if vol ^ trk ^ sec == chk and trk == track and sec < SECTORS and len(body) == 343 and all(b in DECODE for b in body):
                v, buf = 0, []
                for b in body[:342]:
                    v ^= DECODE[b]
                    buf.append(v)
                if v == DECODE[body[342]]:
                    data = bytes((buf[86 + k] << 2 & 0xFF) | (buf[k % 86] >> 2 * (k // 86) & 1) << 1 | (buf[k % 86] >> 2 * (k // 86) >> 1 & 1)
                                 for k in range(256))
                    got[DOS_ORDER[sec]] = data
                    seen["volume"] = vol
                else:
                    seen["bad"] += 1
            elif DOS_ORDER[sec & 15] not in got:
                seen["bad"] += 1
        i = nibs.find(b"\xd5\xaa\x96", i + 3)
    return got, seen


def woz_tracks(b):
    """[a track's disk bytes, or b"" where the image has none] of a .woz image."""
    chunks, at = {}, 12
    while at + 8 <= len(b):
        n = struct.unpack_from("<I", b, at + 4)[0]
        chunks[b[at:at + 4]] = (at + 8, n)
        at += 8 + n
    if b"INFO" not in chunks or b"TMAP" not in chunks or b"TRKS" not in chunks:
        raise FormatError("the .woz image lacks its INFO, TMAP or TRKS chunk")
    if b[chunks[b"INFO"][0] + 1] != 1:
        raise FormatError("a 3.5-inch disk: the pack reads 5.25-inch disks")
    crc = struct.unpack_from("<I", b, 8)[0]
    if crc and binascii.crc32(b[12:]) & 0xFFFFFFFF != crc:
        raise FormatError("the .woz image does not hold its own checksum (a damaged copy)")
    tmap, trks = chunks[b"TMAP"][0], chunks[b"TRKS"][0]
    out = []
    for t in range(TRACKS):
        k = b[tmap + t * 4]
        if k == 0xFF:
            out.append(b"")
        elif b[:4] == b"WOZ1":
            e = trks + k * 6656
            out.append(disk_bytes(b[e:e + 6646], struct.unpack_from("<H", b, e + 6648)[0]))
        else:
            start, count, bits = struct.unpack_from("<HHI", b, trks + k * 8)
            out.append(disk_bytes(b[start * 512:(start + count) * 512], bits))
    return out


def reorder(b, order):
    out = bytearray(SIZE)
    for t in range(TRACKS):
        for k in range(SECTORS):
            s = (t * SECTORS + k) * 256
            d = (t * SECTORS + order[k]) * 256
            out[d:d + 256] = b[s:s + 256]
    return bytes(out)


class Disk:
    """One disk image read: `image` (the 143,360 bytes in DOS order), `missing` {(track, sector)}, `container`, `volume`."""

    def __init__(self, raw, name=""):
        raw = bytes(raw)
        ext = Path(name).suffix.lower()
        self.missing, self.volume, self.container = set(), None, None
        if raw[:4] == b"2IMG":
            head, order, off, n = struct.unpack_from("<H", raw, 8)[0], *struct.unpack_from("<I", raw, 12), *struct.unpack_from("<II", raw, 24)
            self.container = "2mg"
            raw = raw[off or head:][:n or None]
            ext = {0: ".dsk", 1: ".po", 2: ".nib"}.get(order, "")
        if raw[:3] == b"WOZ" and raw[4:8] == WOZ_MAGIC:
            self.container = raw[:4].decode().lower()
            self._bitstream(woz_tracks(raw))
        elif len(raw) == TRACKS * NIB_TRACK and ext == ".nib":
            self.container = self.container or "nib"
            # a turn and a bit, as for a bit stream: a sector may cross the end of the track
            self._bitstream([raw[t * NIB_TRACK:(t + 1) * NIB_TRACK] + raw[t * NIB_TRACK:t * NIB_TRACK + 1000] for t in range(TRACKS)])
        elif len(raw) == SIZE:
            self.container = self.container or ext.lstrip(".") or "dsk"
            self.image = reorder(raw, PO_ORDER) if ext == ".po" else raw
        else:
            raise FormatError(f"{len(raw)} bytes{' named ' + ext if ext else ''}: no 5.25-inch, 16-sector disk image the pack reads "
                              "(.woz, .nib, .dsk, .do, .po or a .2mg around one of them)")
        self.filesystem = self._filesystem()

    def _bitstream(self, tracks):
        img, thirteen, none = bytearray(SIZE), 0, []
        for t, nibs in enumerate(tracks):
            got, seen = track_sectors(nibs, t)
            thirteen += seen["thirteen"] and not got
            self.volume = seen.get("volume", self.volume)
            if not got:
                none.append(t)
            for s in range(SECTORS):
                if s in got:
                    img[(t * SECTORS + s) * 256:(t * SECTORS + s + 1) * 256] = got[s]
                else:
                    self.missing.add((t, s))
        if len(none) == TRACKS:
            raise FormatError("13-sector tracks (DOS 3.2 or earlier): the pack reads 16-sector disks" if thirteen else
                              "no track holds a 16-sector address and data field (an unformatted or a copy-protected disk)")
        self.image = bytes(img)

    def sector(self, t, s):
        if not (0 <= t < TRACKS and 0 <= s < SECTORS):
            raise FormatError(f"track {t} sector {s} is outside the disk")
        if (t, s) in self.missing:
            raise FormatError(f"track {t} sector {s} does not read (no field with a good checksum: copy protection or damage)")
        o = (t * SECTORS + s) * 256
        return self.image[o:o + 256]

    def _filesystem(self):
        v = self.image[17 * 16 * 256:][:256]
        if v[0x27] == 122 and v[0x35] == 16 and v[0x36:0x38] == b"\x00\x01" and v[1] < TRACKS and v[2] < SECTORS:
            return "dos33"
        b2 = self.image[11 * 256:12 * 256]              # block 2 of either block file system
        if b2[4] >> 4 == 0xF and 1 <= b2[4] & 15 <= 15 and b2[0:2] == b"\0\0":
            return "prodos"
        if b2[0:2] == b"\0\0" and b2[2] == 6 and 1 <= b2[6] <= 7:
            return "pascal"
        return None

    # -- DOS 3.3
    def catalog(self):
        """[{name, type, locked, sectors, list: (track, sector)}] in catalog order, deleted files left out."""
        if self.filesystem != "dos33":
            raise FormatError({"prodos": "a ProDOS disk: the pack reads DOS 3.3 disks", "pascal": "a Pascal disk: the pack reads DOS 3.3 disks"}
                              .get(self.filesystem, "no DOS 3.3 catalog on track 17 (a disk that loads its game by its own code)"))
        out, v = [], self.sector(17, 0)
        t, s, seen = v[1], v[2], set()
        while t and (t, s) not in seen:
            seen.add((t, s))
            c = self.sector(t, s)
            for k in range(7):
                e = c[0x0B + 35 * k:0x0B + 35 * (k + 1)]
                if e[0] in (0, 0xFF):
                    continue
                name = "".join(chr(x & 0x7F) if x & 0x7F >= 0x20 else f"\\x{x:02x}" for x in e[3:33]).rstrip()
                out.append({"name": name, "type": TYPES.get(e[2] & 0x7F, f"{e[2] & 0x7F:02X}"), "locked": bool(e[2] & 0x80),
                            "sectors": e[33] | e[34] << 8, "list": (e[0], e[1])})
            t, s = c[1], c[2]
        return out

    def entry(self, name):
        e = next((x for x in self.catalog() if x["name"] == name), None)
        if e is None:
            raise FormatError(f"no file {name!r} in the catalog ({', '.join(x['name'] for x in self.catalog()) or 'empty'})")
        return e

    def sectors_of(self, name):
        """[(track, sector)] of a file's data, in order; None for a hole of a sparse file."""
        out, (t, s), seen = [], self.entry(name)["list"], set()
        while t and (t, s) not in seen:
            seen.add((t, s))
            ts = self.sector(t, s)
            pairs = [(ts[k], ts[k + 1]) for k in range(0x0C, 0x100, 2)]
            out += [p if p[0] else None for p in pairs]
            t, s = ts[1], ts[2]
        while out and out[-1] is None:
            out.pop()
        return out

    def stored(self, name):
        return b"".join(self.sector(*p) if p else bytes(256) for p in self.sectors_of(name))

    def binary(self, name):
        """(load address, the program's bytes) of a binary file."""
        b = self.stored(name)
        if len(b) < 4:
            raise FormatError(f"{name}: no binary header")
        load, n = b[0] | b[1] << 8, b[2] | b[3] << 8
        if len(b) < 4 + n or load + n > 0x10000 or not n:
            raise FormatError(f"{name}: its header says {n} bytes at ${load:04X} and the file holds {len(b) - 4}")
        return load, b[4:4 + n]

    def basic(self, name):
        b = self.stored(name)
        return b[2:2 + (b[0] | b[1] << 8)]

    def with_binary(self, name, load, data):
        """The disk's 143,360 bytes with the binary file's header and bytes replaced by these; the rest of its last sector and
        every other sector stay the disk's."""
        secs = self.sectors_of(name)
        blob = struct.pack("<HH", load, len(data)) + bytes(data)
        if len(blob) > 256 * len(secs):
            raise FormatError(f"{name}: {len(data)} bytes do not fit in the file's {len(secs)} sectors")
        img = bytearray(self.image)
        for k in range(0, len(blob), 256):
            if secs[k // 256] is None:
                raise FormatError(f"{name}: sector {k // 256} of the file is a hole")
            t, s = secs[k // 256]
            part = blob[k:k + 256]
            o = (t * SECTORS + s) * 256
            img[o:o + len(part)] = part
        return bytes(img)

    def commands(self):
        """The 28 command words of this disk's DOS in table order, or the usual ones when its boot tracks hold no such table."""
        out, at = [], COMMAND_TABLE
        while len(out) < len(COMMANDS) and at < COMMAND_TABLE + 256:
            w = ""
            while at < COMMAND_TABLE + 256:
                b = self.image[at]
                at += 1
                w += chr(b & 0x7F)
                if b & 0x80:
                    break
            if not all("!" <= c < "\x7f" for c in w) or len(w) > 10:
                return COMMANDS
            out.append(w)
        return tuple(out) if len(out) == len(COMMANDS) else COMMANDS

    def greeting(self):
        """The name of the program DOS runs when the disk starts, or None."""
        b = self.image[GREETING:GREETING + 30]
        if not all(0xA0 <= x < 0xFF for x in b):
            return None
        return "".join(chr(x & 0x7F) for x in b).rstrip() or None

    def start_chain(self):
        """({steps: [{file, type, by}], program: NAME or None, why}): from the greeting program through the RUN and BRUN
        commands of BASIC programs to the first binary program."""
        files = {e["name"]: e for e in self.catalog()}
        words = dict(zip(COMMANDS, self.commands()))
        name, by, steps = self.greeting(), "the greeting program's name in the boot tracks", []
        while name and name in files and name not in [s["file"] for s in steps]:
            steps.append({"file": name, "type": files[name]["type"], "by": by})
            if files[name]["type"] == "B":
                return {"steps": steps, "program": name, "why": None}
            if files[name]["type"] != "A":
                return {"steps": steps, "program": None, "why": f"{name} is a {TYPE_NAMES.get(files[name]['type'], 'file')} file"}
            nxt = next(((n, f"line {ln} of {name} gives DOS the command {text!r} ({cmd})") for ln, text in quoted(self.basic(name))
                        for cmd, n in [command(text, words)] if n), None)
            if nxt is None:
                return {"steps": steps, "program": None, "why": f"{name} runs no other program with RUN or BRUN"}
            name, by = nxt
        return {"steps": steps, "program": None, "why": f"{name!r} is not in the catalog" if name else "the boot tracks name no greeting program"}


def command(text, words):
    """("RUN"|"BRUN", the file name) when a string of a BASIC program is that command in the disk's own words, else (None, None)."""
    text = text.lstrip("\x04")
    order = sorted(words.items(), key=lambda kv: -len(kv[1]))
    key = next((k for k, w in order if text.startswith(w)), None)
    if key not in ("RUN", "BRUN"):
        return None, None
    return key, text[len(words[key]):].split(",")[0].strip() or None


def basic_lines(prog):
    """[(line number, the line's bytes)] of a tokenised Applesoft program."""
    out, at = [], 0
    while at + 4 <= len(prog) and (prog[at] or prog[at + 1]):
        end = prog.find(b"\0", at + 4)
        end = len(prog) if end < 0 else end
        out.append((prog[at + 2] | prog[at + 3] << 8, prog[at + 4:end]))
        at = end + 1
    return out


def quoted(prog):
    """[(line number, text)] of every quoted string, in order."""
    out = []
    for ln, b in basic_lines(prog):
        out += [(ln, "".join(chr(c & 0x7F) for c in p)) for p in b.split(b'"')[1::2]]
    return out


def listing(prog):
    """The program as Applesoft's LIST would show it, near enough to read."""
    rows = []
    for ln, b in basic_lines(prog):
        text = "".join(f" {TOKENS[c - 0x80]} " if 0x80 <= c < 0x80 + len(TOKENS) else chr(c & 0x7F) if c & 0x7F >= 0x20 else f"\\x{c:02x}" for c in b)
        rows.append(f"{ln} " + " ".join(text.split()))
    return "\n".join(rows) + "\n"


def read(path):
    p = Path(path)
    try:
        return Disk(p.read_bytes(), p.name)
    except (struct.error, IndexError):
        raise FormatError("the image is cut short: its header names tracks the file does not hold") from None


def facts(path):
    """The flat facts an intake's fingerprint takes, and pack-fit.json's row asks for: `disk_reads` (the pack reads the
    sectors), `disk_filesystem`, `disk_start` ("binary" when the start chain reaches a binary program),
    `disk_image_sha1` (of the sectors in DOS order, the same for every image format) and `executable`, that program with its hashes."""
    try:
        d = read(path)
    except FormatError as e:
        return {"disk_reads": False, "disk_note": str(e)}
    out = {"disk_reads": True, "disk_sectors_read": TRACKS * SECTORS - len(d.missing), "disk_filesystem": d.filesystem or "none",
           "disk_volume": d.volume, "disk_image_sha1": hashlib.sha1(d.image).hexdigest() if not d.missing else None}
    if d.filesystem != "dos33":
        try:
            d.catalog()
        except FormatError as e:
            out["disk_note"] = str(e)
        out["disk_start"] = "other"
    else:
        try:
            ch = d.start_chain()
            out.update({"disk_files": len(d.catalog()), "disk_start": "binary" if ch["program"] else "other", "disk_program": ch["program"]})
            if ch["program"]:
                load, data = d.binary(ch["program"])
                out["disk_program_span"] = f"${load:04X}, {len(data)} bytes"
                out["executable"] = {"name": ch["program"], "size": len(data), "kind": "dos33-program",
                                     "hashes": {k: hashlib.new(k, data).hexdigest() for k in ("sha1", "md5", "sha256")}}
            else:
                out["disk_note"] = ch["why"]
        except FormatError as e:
            out.update({"disk_start": "other", "disk_note": str(e)})
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0], formatter_class=argparse.RawDescriptionHelpFormatter, epilog=__doc__)
    ap.add_argument("verb", choices=("identify", "catalog", "sectors", "file"))
    ap.add_argument("image")
    ap.add_argument("name", nargs="?")
    ap.add_argument("--out")
    ap.add_argument("--json", action="store_true")
    a = ap.parse_args()
    if not Path(a.image).is_file():
        print(f"{a.image}: no such file", file=sys.stderr)
        return 2
    if a.verb == "identify":
        f = facts(a.image)
        print("\n".join(f"{k}: {v}" for k, v in f.items()))
        if a.json:
            print(json.dumps(f))
        return 0 if f["disk_reads"] else 1
    if (a.verb in ("sectors", "file") and not a.out) or (a.verb == "file" and not a.name):
        print(f"{a.verb}: --out PATH{' and the file name' if a.verb == 'file' else ''} needed", file=sys.stderr)
        return 2
    try:
        d = read(a.image)
        if a.verb == "sectors":
            Path(a.out).write_bytes(d.image)
            print(f"{TRACKS * SECTORS - len(d.missing)} of {TRACKS * SECTORS} sectors read -> {a.out}")
        elif a.verb == "file":
            e = d.entry(a.name)
            data = d.binary(a.name)[1] if e["type"] == "B" else d.basic(a.name) if e["type"] in "AI" else d.stored(a.name)
            Path(a.out).write_bytes(data)
            print(f"{a.name}: {len(data)} bytes -> {a.out}")
        else:
            print(f"{d.container}: {TRACKS * SECTORS - len(d.missing)} of {TRACKS * SECTORS} sectors read, volume {d.volume}")
            for e in d.catalog():
                extra = f", ${d.binary(e['name'])[0]:04X}, {len(d.binary(e['name'])[1])} bytes" if e["type"] == "B" else ""
                print(f"  {'*' if e['locked'] else ' '}{e['type']} {e['sectors']:3d} {e['name']}{extra}")
            changed = [f"{u} is {w}" for u, w in zip(COMMANDS, d.commands()) if u != w]
            print(f"DOS command words: {'; '.join(changed) if changed else 'the usual ones'}")
            ch = d.start_chain()
            print("start: " + "; ".join(f"{s['file']} ({TYPE_NAMES.get(s['type'], s['type'])}): {s['by']}" for s in ch["steps"])
                  + (f"; stops: {ch['why']}" if ch["why"] else ""))
    except FormatError as e:
        print(f"{Path(a.image).name}: {e}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
