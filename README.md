<p align="center">
  <img src="assets/banner.jpg" alt="Blood Craft Anything — Study Any Software, Rebuild Natively in Blood" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/language-Blood%20v0.0.26-D65359?style=flat-square" alt="Blood v0.0.26" />
  <img src="https://img.shields.io/badge/tools-39%20MCP%20%2B%20CLI-D69E5C?style=flat-square" alt="39 MCP + CLI Tools" />
  <img src="https://img.shields.io/badge/unsafe-0%20blocks-7FB38A?style=flat-square" alt="Zero Unsafe" />
  <img src="https://img.shields.io/badge/license-Apache--2.0-9BA294?style=flat-square" alt="Apache-2.0" />
</p>

# Blood Craft Anything

A standalone, zero-GC native reverse-engineering, evidence-first software investigation, and **Build-in-Blood** reconstruction workbench written in [Blood](https://github.com/anomalyco/blood) — inspired by [Craft Anything](https://github.com/forgoneops/craft-anything).

**Study any software -> Record evidence-backed findings -> Rebuild natively in Blood -> Verify parity.**

```mermaid
flowchart LR
  Target["Shipped Target\n(ELF / PE / Mach-O / WASM / APK / ASAR / SQLite / JS)"] --> Study["L0-L1 Study Engine\n(Formats, Entropy, ELF64, Symbols, Disasm, Archives, JS)"]
  Study --> Evidence["L0 Evidence Ledger\n(Observed / Derived / Inferred + ev-* Citations)"]
  Evidence --> Build["L3 Build in Blood\n(SPEC.md + package.blood + main.blood + Agent CLI)"]
  Build --> Check["L1 Rebuild Check\n(blood check/test/build + Parity Score)"]
  Check --> Ready["Single Native Blood Binary"]
```

## Architecture (L0–L6 Layered Engine)

| Layer | Module | Capabilities |
|---|---|---|
| L0 | `evidence.blood` | Evidence-first working memory (`Brief`, `PlanStep`, `Hypothesis`, `Finding`, `Unknown`, `Journal`, `Handoff`), typed epistemic `ClaimKind` (`Observed` / `Derived` / `Inferred`), mandatory `ev-*` citation enforcement, atomic JSON persistence, Markdown report generator |
| L0 | `formats.blood` | Pure-Blood magic-byte inspector (`ELF64/32`, `PE/COFF`, `Mach-O/Fat`, `WASM` LEB128 section parser, `Android APK`, `ZIP`, `Electron ASAR`, `SQLite3`, `PDF`, `PNG/JPEG`, `GZIP/ZSTD`), integer milli-bit Shannon entropy (`packed_suspect >= 7200`), FNV-1a fingerprint, tagged string extractor (`url`, `secret_suspect`, `path`) |
| L1 | `native_re.blood` | Pure-Blood **ELF64 section header table** parser (`.shstrtab`, virtual addresses, flags `W/A/X`, per-section entropy), dynamic libraries (`NEEDED`), demangled symbol extraction (`nm -C`), and function disassembly (`objdump -d -C`) |
| L1 | `pe_macho.blood` | Pure-Blood **Windows PE32/PE32+** section/subsystem/entropy parser and **Apple Mach-O 64-bit** `LC_SEGMENT_64` + `LC_LOAD_DYLIB` parser |
| L1 | `dex_mobile.blood` | Pure-Blood **Android Dalvik (`.dex`)** header, version, and class/method/field/string table parser |
| L1 | `hex_search.blood` | Paged offset + hex + ASCII binary viewer (`hexdump`) and wildcard hex byte-signature scanner (`byte-search`, e.g. `7f 45 4c 46 ?? 01`) |
| L1 | `archives_db.blood` | Pure-Blood **ZIP / Android APK / JAR / IPA** local header scanner, pure-Blood **Electron `.asar`** Pickle header & JSON tree reader, and read-only **SQLite3** page size / `.tables` / `.schema` inspector |
| L1 | `js_web.blood` | JavaScript / TypeScript / Electron bundle scanner extracting `fetch`/`axios`/`WebSocket` endpoints, Electron IPC channels (`ipcRenderer`/`ipcMain`), and hardcoded secret suspects |
| L1 | `analysis.blood` | Target triage, paged string search with explicit byte coverage ("Absence is not proof"), two-target fingerprint/entropy/string diffing, and `rebuild_check` parity scorer |
| L1 | `ioc_bridges.blood` | Pure-Blood IOC & crypto-constant extractor (`URLs`, `IPv4`, `emails`, `PEM`, `AES_SBOX`, `SHA256_H0`), 12-engine host PATH prober, and optional headless `rizin`/`r2` bridge |
| L1 | `har_taste.blood` | `.har` traffic-to-binary URL attribution (`har-map`), `extract-taste` design token extractor (`extract-taste`), and `graphify`-style binary dependency & endpoint Mermaid graph (`graph`) |
| L2 | `oracle_harden.blood` | Differential **Oracle** (`oracle`: runs original vs rebuilt binaries and diffs exit/stdout/stderr/latency) and **`reaproof`** self-hardening audit (`reaproof`: scores leaked secrets, dev paths, source maps, and unstripped DWARF) |
| L2 | `clean_room.blood` | Default-on **Clean Room** boundary (refuses reading target internals until `--deep`) + strict `--read-root` / `--write-root` path containment |
| L3 | `builder.blood` | **Build in Blood** reconstruction engine: generates `package.blood`, `main.blood`, and clean-room `SPEC.md`, optionally invokes a coding agent (`--agent grok|claude|codex`), runs `blood check` / `blood test` / `blood build`, and scores parity |
| L4 | `engine.blood` | Unified `ToolSpec` registry (**39 tools across 12 dynamic toolsets**) shared by CLI, MCP, and Web UI |
| L5 | `mcp.blood` | Interactive line-delimited JSON-RPC 2.0 MCP stdio server (`initialize`, `tools/list`, `tools/call`, `resources/list`, `resources/read` `evidence://<id>`) |
| L6 | `server.blood` + `ui_html.blood` + `main.blood` | Loopback HTTP Workbench UI (`http://127.0.0.1:4174`, Apple HIG + 45° cut corners, XSS-safe DOM) and full CLI |

## Quick Start

```sh
# Verify & build from source (Blood v0.0.26)
blood pkg lock
blood check
blood lint
blood lint --dead --entry blood_craft_anything.main
blood test
blood build -o blood-craft-anything

# Native Reverse-Engineering CLI
./blood-craft-anything doctor
./blood-craft-anything triage /path/to/binary
./blood-craft-anything elf-sections /path/to/elf64
./blood-craft-anything symbols /path/to/elf64 main
./blood-craft-anything disasm /path/to/elf64 main
./blood-craft-anything zip /path/to/app.apk
./blood-craft-anything asar /path/to/app.asar
./blood-craft-anything sqlite /path/to/app.db
./blood-craft-anything js-scan /path/to/bundle.js
./blood-craft-anything compare v1.bin v2.bin
./blood-craft-anything rebuild-check orig.bin rebuilt.bin

# Study -> Build natively in Blood (with optional coding agent)
./blood-craft-anything build-blood /path/to/target ./rebuilt-in-blood
./blood-craft-anything build-blood /path/to/target ./rebuilt-in-blood --agent grok

# Interactive MCP Server & Local Workbench UI
./blood-craft-anything mcp --deep --all-tools --read-root /workspace
./blood-craft-anything serve --port 4174
```

## License

Apache License 2.0 — see [LICENSE](LICENSE).
