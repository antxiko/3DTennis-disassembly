# 3D Tennis - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **3D Tennis** (ASCII, 1983) for the MSX, a 16 KB cartridge.

- **100 %** of the binary explained: 2,689 bytes of code and 13,695 of named data; not one byte unassigned.
- **58.4 %** of the instructions commented, 140 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The 428 lines of BASIC, explained, and as text in `src/tennis3d.bas`.
- The piece of another cartridge left inside, and what chance decides: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/3DTennis-disassembly/>
(in Spanish: <https://antxiko.github.io/3DTennis-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `tennis3d.rom` (sha1 `8f71dddd...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
