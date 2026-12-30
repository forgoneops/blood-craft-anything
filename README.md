<p align="center">
  <img src="assets/banner.jpg" alt="Blood Craft Anything — Study Any Software, Rebuild Natively in Blood" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-v2.0.0-D69E5C?style=flat-square" alt="v2.0.0" />
  <img src="https://img.shields.io/badge/language-Blood%20v0.0.26-D65359?style=flat-square" alt="Blood v0.0.26" />
  <img src="https://img.shields.io/badge/tools-56%20MCP%20%2B%20CLI-D69E5C?style=flat-square" alt="56 MCP + CLI Tools" />
  <img src="https://img.shields.io/badge/MCP-2024--11--05-7FB38A?style=flat-square" alt="MCP 2024-11-05" />
  <img src="https://img.shields.io/badge/unsafe-0%20blocks-7FB38A?style=flat-square" alt="Zero Unsafe" />
  <img src="https://img.shields.io/badge/license-Apache--2.0-9BA294?style=flat-square" alt="Apache-2.0" />
</p>

# Blood Craft Anything

A standalone, zero-GC native reverse-engineering, evidence-first software investigation, and **Build-in-Blood** reconstruction workbench written in [Blood](https://github.com/anomalyco/blood) — inspired by [Craft Anything](https://github.com/forgoneops/craft-anything).

**Study any software -> Record evidence-backed findings -> Export Markdown/SARIF 2.1.0 -> Rebuild natively in Blood -> Verify parity, checksec & hardening.**

```mermaid
flowchart LR
  Target["Shipped Target\n(ELF / PE / Mach-O / WASM / APK / DEX / ASAR / SQLite / PCAP / Java / .NET / GGUF / Safetensors / Godot / Unity / Unreal)"] --> Study["L0-L1 Study Engine\n(Pure-Blood Parsers, x86_64/ARM64 Scan, Carving, Checksec, Runtime, IOCs)"]
  Study --> Evidence["L0 Evidence Ledger\n(Observed / Derived / Inferred + ev-* Citations + SARIF 2.1.0)"]
  Evidence --> Build["L3 Build in Blood v2\n(SPEC.md + package.blood + spec.blood + main.blood + Agent CLI)"]
  Build --> Check["L1-L2 Verification\n(blood check/lint/test/build + Oracle Diff + checksec + reaproof)"]
  Check --> Ready["Hardened Native Blood Binary"]
```

## Why Blood Craft Anything v2.0.0

| Dimension | Original Craft Anything (Rust) | Blood Craft Anything v2.0.0 (Blood) |
|---|---|---|
| Binary footprint & safety | ~320k LOC Rust + egui desktop stack | Single 1.8 MB native ELF64 binary (PIE + NX + Full RELRO + Canary = Checksec `A`), zero GC, `0` unsafe blocks |
| Static parsers | Rust + external RE wrappers | 100% pure-Blood zero-dep parsers: ELF64, PE32+, Mach-O 64, DEX, WASM Imports/Exports, ZIP/APK, Electron ASAR, PCAP/PCAPNG, Java `.class`, .NET CLR, Python `.pyc`, GGUF & Safetensors AI models, Godot `.pck` / UnityFS / Unreal `.pak`, Apple `bplist00`, JS SourceMap v3, x86_64 & ARM64 scanners, binwalk-style firmware carver |
| Binary hardening | External / manual | Built-in pure-Blood **`checksec`** (PIE, NX, Partial/Full RELRO, Canary, FORTIFY) + **`reaproof`** leak grader + PEM/DER/Authenticode/Apple CodeSign detector |
| Epistemic & CI rigor | Markdown reports | Typed `ClaimKind` (`Observed`/`Derived`/`Inferred`), mandatory `ev-*` citation gating, explicit byte coverage, **SARIF 2.1.0** export |
| MCP server | Custom / desktop-coupled | Spec-compliant **MCP 2024-11-05** stdio server (`initialize`, `ping`, `tools/list` with `inputSchema`, `tools/call` with JSON object args, `notifications/tools/list_changed`, `evidence://` resources) |
| Reconstruction target | External language scaffolding | Native **Build-in-Blood v2**: multi-module Blood project (`package.blood`, `spec.blood`, `main.blood`, `SPEC.md`, `.gitignore`) auto-verified by `blood check`, `blood lint`, `blood test`, `blood build`, and `reaproof` |

## Architecture (L0–L6 Layered Engine, 24 `.blood` modules)

| Layer | Module | Capabilities |
|---|---|---|
| L0 | `evidence.blood` | Evidence-first working memory (`Brief`, `PlanStep`, `Hypothesis`, `Finding`, `Unknown`, `Journal`, `Handoff`), typed `ClaimKind`, mandatory `ev-*` citation enforcement, atomic JSON persistence, Markdown & **SARIF 2.1.0** report generators |
| L0 | `formats.blood` | Pure-Blood magic-byte inspector (`ELF64/32`, `PE/COFF`, `Mach-O/Fat`, `WASM`, `APK`, `ZIP`, `ASAR`, `SQLite3`, `PDF`, `Image`, `GZIP/ZSTD`), integer milli-bit Shannon entropy (`packed_suspect >= 7200`), FNV-1a fingerprint, tagged string extractor |
| L1 | `native_re.blood` | Pure-Blood **ELF64 section header table** parser (`.shstrtab`, virtual addresses, flags `W/A/X`, per-section entropy), `NEEDED` dynamic libs, demangled symbols (`nm -C`), and disassembly (`objdump -d -C`) |
| L1 | `disasm_native.blood` | Pure-Blood **x86_64** (`endbr64`, `push rbp; mov rbp, rsp`, `call rel32`, `syscall`, `ret`) & **ARM64/AArch64** (`stp x29, x30`, `bl`, `svc #0`, `ret`) scanners + optional `analyzeHeadless` Ghidra bridge |
| L1 | `pe_macho.blood` | Pure-Blood **Windows PE32/PE32+** section/subsystem/entropy parser and **Apple Mach-O 64-bit** `LC_SEGMENT_64` + `LC_LOAD_DYLIB` parser |
| L1 | `dex_mobile.blood` | Pure-Blood **Android Dalvik (`.dex`)** header & table counts parser |
| L1 | `dotnet_jvm.blood` | Pure-Blood **Java `.class`** (`0xCAFEBABE`, JVM release, UTF-8 constant pool) & **.NET CLR** PE `DataDirectory[14]` detector |
| L1 | `ai_game_formats.blood` | Pure-Blood **GGUF** & **Safetensors** AI model inspector, **Godot `.pck`** / **UnityFS** / **Unreal `.pak`** game archive inspector, and **Python `.pyc`** (3.8–3.13) parser |
| L1 | `runtime_smap.blood` | Pure-Blood runtime/packer fingerprinter (**Go, Rust, Blood, Swift, Bun SEA, Node SEA, PyInstaller, UPX, Electron Fuses**), **JS Source Map v3** leak inspector, and **Apple `bplist00`** parser |
| L1 | `security_checksec.blood` | Pure-Blood ELF64 **`checksec`** (PIE, NX, Partial/Full RELRO, Stack Canary, FORTIFY) and **PEM / ASN.1 DER / Authenticode / Apple CodeSignature** detector |
| L1 | `firmware_wasm.blood` | Pure-Blood `binwalk`-style **embedded container carver** (ELF, ZIP, ZSTD, SquashFS, uImage, PNG, PDF, SQLite3, PEM) + deep **WebAssembly** Import/Export decoder |
| L1 | `pcap_net.blood` | Pure-Blood classic **PCAP** & **PCAPNG** packet capture parser extracting IPv4 TCP/UDP flows and HTTP `Host:` headers |
| L1 | `hex_search.blood` | Paged hex dump (`hexdump`) and wildcard hex byte-signature scanner (`byte-search`) |
| L1 | `archives_db.blood` | Pure-Blood **ZIP/APK/JAR/IPA**, **Electron `.asar`**, and read-only **SQLite3** schema inspector |
| L1 | `js_web.blood` | JS/TS/Electron endpoint, IPC channel, and secret scanner |
| L1 | `analysis.blood` | Target triage, paged string search with explicit byte coverage, two-target diffing, and `rebuild_check` parity scorer |
| L1 | `ioc_bridges.blood` | Pure-Blood IOC & crypto-constant extractor (`URLs`, `IPv4`, `emails`, `PEM`, `AES_SBOX`, `SHA256_H0`), 12-engine PATH prober, and optional `rizin`/`r2` bridge |
| L1 | `har_taste.blood` | `.har` traffic-to-binary URL attribution, `extract-taste` design tokens, and Mermaid binary dependency graph |
| L2 | `oracle_harden.blood` | Differential **Oracle** (`oracle`) and **`reaproof`** self-hardening audit (`0..100`, `A..F`) |
| L2 | `clean_room.blood` | Default-on **Clean Room** boundary + strict `--read-root` / `--write-root` path containment |
| L3 | `builder.blood` | **Build in Blood v2**: multi-module Blood project generator + `blood check`/`lint`/`test`/`build` + parity + `reaproof` |
| L4 | `engine.blood` | Unified `ToolSpec` registry (**56 tools across 18 dynamic toolsets**) shared by CLI, MCP, and Web UI |
| L5 | `mcp.blood` | Spec-compliant **MCP 2024-11-05** JSON-RPC 2.0 stdio server |
| L6 | `server.blood` + `ui_html.blood` + `main.blood` | Loopback HTTP Workbench UI (`http://127.0.0.1:4174`, Apple HIG + 45° cut corners, zero `innerHTML`, `Ctrl+1..5` shortcuts, MCP config snippet) and full CLI |

## Drop-In MCP Config (Claude Code · Codex · Cursor · Antigravity)

```json
{
  "mcpServers": {
    "blood-craft-anything": {
      "command": "blood-craft-anything",
      "args": ["mcp", "--deep", "--all-tools"]
    }
  }
}
```

## Quick Start

```sh
# Verify & build from source (Blood v0.0.26)
blood pkg lock
blood check
blood lint
blood lint --dead --entry blood_craft_anything.main
blood test
blood build -o blood-craft-anything

# Native Reverse-Engineering CLI (56 tools / 18 toolsets)
./blood-craft-anything doctor
./blood-craft-anything checksec /path/to/elf64
./blood-craft-anything runtime /path/to/binary
./blood-craft-anything ai-model /path/to/model.gguf
./blood-craft-anything game-archive /path/to/game.pck
./blood-craft-anything sourcemap /path/to/app.js.map
./blood-craft-anything pyc /path/to/module.pyc
./blood-craft-anything bplist /path/to/Info.plist
./blood-craft-anything certs /path/to/signed.bin
./blood-craft-anything x86-scan /path/to/elf64
./blood-craft-anything carve /path/to/firmware.bin
./blood-craft-anything pcap /path/to/capture.pcap
./blood-craft-anything sarif --data-dir ~/.local/share/blood-craft-anything

# Study -> Build natively in Blood v2 -> Check + Lint + Test + Reaproof
./blood-craft-anything pipeline /path/to/target ./rebuilt-in-blood

# Local Workbench UI
./blood-craft-anything serve --port 4174
```

## License

Apache License 2.0 — see [LICENSE](LICENSE).
