# Blood Craft Anything

A standalone, zero-GC native rewrite and refinement of [Craft Anything](https://github.com/forgoneops/craft-anything) written in **Blood** (`v0.0.26`).

## Architecture (L0–L6 Layered Engine)

| Layer | Module | Role |
|---|---|---|
| L0 | `evidence.blood` | Evidence-first working memory (`Brief`, `PlanStep`, `Hypothesis`, `Finding`, `Unknown`, `Journal`, `Handoff`), epistemic `ClaimKind` (`Observed`/`Derived`/`Inferred`), mandatory `ev-*` citation enforcement, atomic JSON persistence, Markdown report generator |
| L0 | `formats.blood` | Pure-Blood format-aware header parser (`ELF64`/`ELF32`, `PE/COFF`, `Mach-O`/`Fat`, `WASM` with LEB128 section inventory, `Android APK`, `ZIP`, `Electron ASAR`, `SQLite3`, `PDF`, `PNG`/`JPEG`, `GZIP`/`ZSTD`), integer milli-bit Shannon entropy & packed-binary detector, FNV-1a fingerprint, tagged string extractor (`url`, `secret_suspect`, `path`) |
| L1 | `analysis.blood` | Target triage, paged string search with explicit byte coverage ("Absence is not proof"), two-target fingerprint/entropy/string diffing, and `rebuild_check` parity scorer |
| L2 | `clean_room.blood` | Default-on Clean Room guard (refuses target internal reads until `--deep`) + strict `--read-root` / `--write-root` path containment (`AGENTS.md` Rule #18) |
| L3 | `builder.blood` | **Build in Blood** reconstruction engine: generates a clean-room `package.blood`, `main.blood`, and `SPEC.md` from studied targets, runs `blood check`, `blood test`, `blood build`, and computes `rebuild_check` parity |
| L4 | `engine.blood` | Unified `ToolSpec` registry (19 tools across 6 dynamic toolsets) and single-source-of-truth dispatcher shared by CLI, MCP, and Web UI |
| L5 | `mcp.blood` | Interactive line-delimited JSON-RPC 2.0 MCP stdio server (`initialize`, `tools/list`, `tools/call`, `resources/list`, `resources/read` `evidence://<id>`) |
| L6 | `server.blood` + `ui_html.blood` + `main.blood` | Loopback HTTP Workbench UI (`http://127.0.0.1:4174`, Apple HIG + 45° cut corners, XSS-safe DOM) and full CLI |

## Improvements Over Original Craft Anything
1. **Type-Enforced Epistemic Discipline:** Every `EvidenceRecord` and `Finding` carries a typed `ClaimKind` (`Observed`, `Derived`, `Inferred`), and `record_finding` rejects any claim without at least one existing `ev-*` citation.
2. **Built-in Secret & URL Tagging + Entropy Packing Detector:** Every string extracted during triage is automatically tagged (`url`, `secret_suspect`, `path`, `plain`) alongside integer milli-bit Shannon entropy (`packed_suspect` when `>= 7200` milli-bits).
3. **Zero-GC Single Native Binary:** Compiles to one ~2 MB native binary with zero external runtime dependencies, zero `unsafe` blocks, and interactive line-by-line MCP stdio streaming.

## Commands

```sh
blood check
blood lint
blood lint --dead --entry blood_craft_anything.main
blood test
blood build -o blood-craft-anything

./blood-craft-anything doctor
./blood-craft-anything triage /path/to/binary
./blood-craft-anything strings /path/to/binary https
./blood-craft-anything compare v1.bin v2.bin
./blood-craft-anything rebuild-check orig.bin rebuilt.bin
./blood-craft-anything build-blood /path/to/target ./rebuilt-in-blood
./blood-craft-anything mcp --deep --all-tools --read-root /workspace
./blood-craft-anything serve --port 4174
```
