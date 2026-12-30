<p align="center">
  <img src="assets/banner.jpg" alt="Blood Craft Anything — Study Any Software, Rebuild Natively in Blood" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-v1.0.0-D69E5C?style=flat-square" alt="v1.0.0" />
  <img src="https://img.shields.io/badge/language-Blood%20v0.0.26-D65359?style=flat-square" alt="Blood v0.0.26" />
  <img src="https://img.shields.io/badge/tools-48%20MCP%20%2B%20CLI-D69E5C?style=flat-square" alt="48 MCP + CLI Tools" />
  <img src="https://img.shields.io/badge/unsafe-0%20blocks-7FB38A?style=flat-square" alt="Zero Unsafe" />
  <img src="https://img.shields.io/badge/license-Apache--2.0-9BA294?style=flat-square" alt="Apache-2.0" />
</p>

# Blood Craft Anything

A standalone, zero-GC native reverse-engineering, evidence-first software investigation, and **Build-in-Blood** reconstruction workbench written in [Blood](https://github.com/anomalyco/blood) — inspired by [Craft Anything](https://github.com/forgoneops/craft-anything).

**Study any software -> Record evidence-backed findings -> Export Markdown/SARIF 2.1.0 -> Rebuild natively in Blood -> Verify parity & hardening.**

```mermaid
flowchart LR
  Target["Shipped Target\n(ELF / PE / Mach-O / WASM / APK / DEX / ASAR / SQLite / PCAP / Java / .NET / Firmware)"] --> Study["L0-L1 Study Engine\n(Pure-Blood Parsers, x86_64/ARM64 Scan, Carving, IOCs, HAR)"]
  Study --> Evidence["L0 Evidence Ledger\n(Observed / Derived / Inferred + ev-* Citations + SARIF 2.1.0)"]
  Evidence --> Build["L3 Build in Blood v2\n(SPEC.md + package.blood + spec.blood + main.blood + Agent CLI)"]
  Build --> Check["L1-L2 Verification\n(blood check/lint/test/build + Oracle Diff + reaproof Grade)"]
  Check --> Ready["Hardened Native Blood Binary"]
```

## Why Blood Craft Anything v1.0.0

| Dimension | Original Craft Anything (Rust) | Blood Craft Anything v1.0.0 (Blood) |
|---|---|---|
| Binary footprint & GC | ~320k LOC Rust + egui desktop stack | Single 1.7 MB native ELF64 binary, zero GC, `0` unsafe blocks |
| Static parsers | External RE tool wrappers + core parsers | 100% pure-Blood zero-dep parsers: ELF64, PE32+, Mach-O 64, DEX, WASM Imports/Exports, ZIP/APK, Electron ASAR, PCAP/PCAPNG, Java `.class`, .NET CLR, x86_64 & ARM64 scanners, binwalk-style firmware carver |
| Epistemic rigor | Evidence notes & findings | Typed `ClaimKind` (`Observed`/`Derived`/`Inferred`) + strict `ev-*` citation gating + explicit byte-coverage reporting |
| Security & CI export | Markdown report | Markdown + **SARIF 2.1.0** (`core_report_sarif`, `GET /api/report.sarif`, `sarif` CLI) |
| Hardening & parity | `rebuild_check` | `rebuild_check` + differential `oracle_diff` + `reaproof_audit` (`0..100`, `A..F`) |
| Reconstruction target | External language scaffolding | Native **Build-in-Blood v2**: multi-module Blood project (`package.blood`, `spec.blood`, `main.blood`, `SPEC.md`, `.gitignore`) auto-verified by `blood check`, `blood lint`, `blood test`, `blood build`, and `reaproof` |
| Web / Traffic / Design | Basic web inspection | `.har` traffic-to-binary attribution (`har_attribute`), `extract_taste` design tokens, Mermaid `binary_graph`, IOC & AES/SHA-256 crypto signature extraction |

## Architecture (L0–L6 Layered Engine)

| Layer | Module | Capabilities |
|---|---|---|
| L0 | `evidence.blood` | Evidence-first working memory (`Brief`, `PlanStep`, `Hypothesis`, `Finding`, `Unknown`, `Journal`, `Handoff`), typed `ClaimKind` (`Observed` / `Derived` / `Inferred`), mandatory `ev-*` citation enforcement, atomic JSON persistence, Markdown & **SARIF 2.1.0** report generators |
| L0 | `formats.blood` | Pure-Blood magic-byte inspector (`ELF64/32`, `PE/COFF`, `Mach-O/Fat`, `WASM`, `Android APK`, `ZIP`, `Electron ASAR`, `SQLite3`, `PDF`, `PNG/JPEG`, `GZIP/ZSTD`), integer milli-bit Shannon entropy (`packed_suspect >= 7200`), FNV-1a fingerprint, tagged string extractor |
| L1 | `native_re.blood` | Pure-Blood **ELF64 section header table** parser (`.shstrtab`, virtual addresses, flags `W/A/X`, per-section entropy), dynamic libraries (`NEEDED`), demangled symbol extraction (`nm -C`), and function disassembly (`objdump -d -C`) |
| L1 | `disasm_native.blood` | Pure-Blood **x86_64** (`endbr64`, `push rbp; mov rbp, rsp`, `call rel32`, `syscall`, `ret`) & **ARM64/AArch64** (`stp x29, x30`, `bl`, `svc #0`, `ret`) machine-code scanners + optional `analyzeHeadless` Ghidra bridge |
| L1 | `pe_macho.blood` | Pure-Blood **Windows PE32/PE32+** section/subsystem/entropy parser and **Apple Mach-O 64-bit** `LC_SEGMENT_64` + `LC_LOAD_DYLIB` parser |
| L1 | `dex_mobile.blood` | Pure-Blood **Android Dalvik (`.dex`)** header, version, and class/method/field/string table parser |
| L1 | `dotnet_jvm.blood` | Pure-Blood **Java `.class`** (`0xCAFEBABE`, JVM release, UTF-8 constant pool) parser & **.NET CLR** PE `DataDirectory[14]` assembly detector |
| L1 | `firmware_wasm.blood` | Pure-Blood `binwalk`-style **embedded container carver** (ELF, ZIP, ZSTD, SquashFS `hsqs`, U-Boot `uImage`, PNG, PDF, SQLite3, PEM) + deep **WebAssembly** Import (sec 2) & Export (sec 7) decoder |
| L1 | `pcap_net.blood` | Pure-Blood classic **PCAP** & **PCAPNG** packet capture parser extracting IPv4 TCP/UDP flows and HTTP `Host:` headers |
| L1 | `hex_search.blood` | Paged offset + hex + ASCII binary viewer (`hexdump`) and wildcard hex byte-signature scanner (`byte-search`, e.g. `7f 45 4c 46 ?? 01`) |
| L1 | `archives_db.blood` | Pure-Blood **ZIP / Android APK / JAR / IPA** local header scanner, **Electron `.asar`** Pickle header & JSON tree reader, and read-only **SQLite3** page size / `.tables` / `.schema` inspector |
| L1 | `js_web.blood` | JavaScript / TypeScript / Electron bundle scanner extracting `fetch`/`axios`/`WebSocket` endpoints, Electron IPC channels, and hardcoded secret suspects |
| L1 | `analysis.blood` | Target triage, paged string search with explicit byte coverage ("Absence is not proof"), two-target fingerprint/entropy/string diffing, and `rebuild_check` parity scorer |
| L1 | `ioc_bridges.blood` | Pure-Blood IOC & crypto-constant extractor (`URLs`, `IPv4`, `emails`, `PEM`, `AES_SBOX`, `SHA256_H0`), 12-engine host PATH prober, and optional headless `rizin`/`r2` bridge |
| L1 | `har_taste.blood` | `.har` traffic-to-binary URL attribution (`har-map`), `extract-taste` design token extractor (`extract-taste`), and Mermaid binary dependency & endpoint graph (`graph`) |
| L2 | `oracle_harden.blood` | Differential **Oracle** (`oracle`: runs original vs rebuilt binaries and diffs exit/stdout/stderr/latency) and **`reaproof`** self-hardening audit (`reaproof`: scores leaked secrets, dev paths, source maps, and unstripped DWARF) |
| L2 | `clean_room.blood` | Default-on **Clean Room** boundary (refuses reading target internals until `--deep`) + strict `--read-root` / `--write-root` path containment |
| L3 | `builder.blood` | **Build in Blood v2**: generates multi-module `package.blood`, `spec.blood`, `main.blood`, `SPEC.md`, `.gitignore`, optionally invokes a coding agent (`--agent grok|claude|codex`), runs `blood check`/`lint`/`test`/`build`, scores parity, and runs `reaproof` |
| L4 | `engine.blood` | Unified `ToolSpec` registry (**48 tools across 16 dynamic toolsets**) shared by CLI, MCP, and Web UI |
| L5 | `mcp.blood` | Interactive line-delimited JSON-RPC 2.0 MCP stdio server (`initialize`, `tools/list`, `tools/call`, `resources/list`, `resources/read` `evidence://<id>`) |
| L6 | `server.blood` + `ui_html.blood` + `main.blood` | Loopback HTTP Workbench UI (`http://127.0.0.1:4174`, Apple HIG + 45° cut corners, zero `innerHTML`, `Ctrl+1..5` shortcuts, Markdown & SARIF export) and full CLI |

## Quick Start

```sh
# Verify & build from source (Blood v0.0.26)
blood pkg lock
blood check
blood lint
blood lint --dead --entry blood_craft_anything.main
blood test
blood build -o blood-craft-anything

# Native Reverse-Engineering CLI (48 tools / 16 toolsets)
./blood-craft-anything doctor
./blood-craft-anything triage /path/to/binary
./blood-craft-anything elf-sections /path/to/elf64
./blood-craft-anything pe-sections /path/to/app.exe
./blood-craft-anything macho /path/to/app.macho
./blood-craft-anything x86-scan /path/to/elf64
./blood-craft-anything arm64-scan /path/to/arm64.bin
./blood-craft-anything carve /path/to/firmware.bin
./blood-craft-anything wasm /path/to/module.wasm
./blood-craft-anything pcap /path/to/capture.pcap
./blood-craft-anything java-class /path/to/Main.class
./blood-craft-anything dotnet /path/to/App.dll
./blood-craft-anything iocs /path/to/binary
./blood-craft-anything reaproof /path/to/rebuilt-binary
./blood-craft-anything sarif --data-dir ~/.local/share/blood-craft-anything

# Study -> Build natively in Blood v2 -> Check + Lint + Test + Reaproof
./blood-craft-anything pipeline /path/to/target ./rebuilt-in-blood
./blood-craft-anything build-blood /path/to/target ./rebuilt-in-blood --agent grok

# Interactive MCP Server & Local Workbench UI
./blood-craft-anything mcp --deep --all-tools --read-root /workspace
./blood-craft-anything serve --port 4174
```

## License

Apache License 2.0 — see [LICENSE](LICENSE).
