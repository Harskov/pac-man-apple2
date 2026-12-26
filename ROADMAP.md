# Roadmap — Pac-Man

The project serves four purposes — preservation, recompilation, porting and learning — and orders its milestones by what helps other people soonest. Each milestone's exit is a file or a record, not a judgment. Generated from `config/milestones.json` and the match records; never edited by hand.

| # | Milestone | Status | Exit judged on |
|---|---|---|---|
| M1 | Contributable | done | public-build.json ok=True; matched outside their unit: 0 |
| M2 | Identified | current | name pass closed: True; unlabelled game functions: 1; review pending: 0 |
| M3 | Platform boundary | done | 19/19 platform functions matched; PLATFORM.md present |
| M4 | Core | done | 212/212 core functions matched; FORMATS.md present |
| M5 | Gameplay | later | 0/0 gameplay functions matched (no function carries the label; the labels are not all written yet) |
| M6 | Complete | done | 234/234 game functions matched; check ok=True |
| M7 | Documented | later | docs.py check on the tree as it stands: 1 gap(s), first: 1 matched function(s) without a purpose line: ['func_803F']; last recorded ok=True (2026-12-26T07:19:13Z) |
| M8 | Behaviour-verified | not required | last behaviour compare ok=None at never |
| M9 | Reverse-engineered | later | names without checked evidence: 0; matches since the last name pass: 1; named types with two layouts: 0 |
| M10 | Designed | later | GAME-DESIGN-DOCUMENT.md Final; gdd.py check ok=False; written at 233 of 233 game functions matched; last name pass 2026-12-20T06:24:25Z; now 234 of 234 game functions matched; last name pass 2026-12-20T06:24:25Z; no audit recorded on this text (S14's closing `gdd.py check --run <run>`) |

Readability debt: 0 function(s) carry a `// !FAKE:` body and 0 carry a lint finding (see CONTRIBUTING.md); a pull request that replaces one with plain source that still matches is welcome.

Reverse-engineering debt: 0 name(s) wait for a fact a script can check (M9); [docs/NAMES.md](docs/NAMES.md) lists every name with its evidence.
