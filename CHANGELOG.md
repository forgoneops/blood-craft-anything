# Changelog

All notable changes to **Blood Craft Anything** are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed
- **Schemaless Protobuf decoder hardening (`wire_protocols.blood`)**: reject malformed 10-byte varints that set bits above bit 63, and use remaining-input checks instead of `pos + n` additions so oversized length prefixes or truncated fixed-width fields fail cleanly rather than overflowing.

## [5.0.0] - 2026-12-31

### Added
- **Unified Headless Terminal Harness (`bleed`, `harness`, `export-skill` in `harness.blood`)**:
  - `blood-craft-anything bleed <target>` merges Shield (`poison-scan`), Inspect (`full-audit`), Code-Graphing (`port-ir`), and Expert Council (`council`) into a single headless terminal command with deterministic `APPROVED` / `VETOED` exit codes.
  - `blood-craft-anything harness <bleed|port|audit|craft> <target>` emits a gate-enforced 5-phase agent execution plan, and `export-skill` generates a universal drop-in `SKILL.md` for Claude Code, Codex, Hermes, Cursor, and Antigravity.
- **Deterministic Expert Council & Runtime-Agnostic Subagent Review (`council.blood`)**:
  - `blood-craft-anything council <target>` runs 4 deterministic pure-Blood VETO gates (Security, Clean-Room & Shield, UI Craft, Zero-Bloat) and emits 4 isolated subagent review briefs (`clean_room_auditor`, `behavior_breaker`, `security_reviewer`, `craft_simplifier`) with zero LLM calls and zero vendor lock-in.
- **Pure-Blood Multi-Language Parser & IR Compiler (`port_lang.blood`)**:
  - `blood-craft-anything port-ir <file>` and `port <file> <out_dir>` parse TypeScript/JS, Python, Go, Rust, and C/C++ into a unified `PortIR` and emit a compiling, zero-dependency pure-Blood project.
- **100% Pure-Blood Behavioral Observation & Replay (`task_flow.blood`)**:
  - `behavior-observe` and `behavior-verify` run natively via Blood Browser (zero Python, zero Playwright, zero Chromium) and track explicit `behavior_status` separately from build success.
- **Version Sync**: synced CLI, MCP `serverInfo`, and HTTP `/api/health` to `5.0.0` (55/55 tests PASS, 0 lint, 0 dead).

## [4.4.0] - 2026-12-31

### Added
- Build Linux x86_64, macOS arm64 and Windows x86_64 binaries natively. Cross-build Intel macOS on Apple Silicon and run it on Intel before uploading a single release with shared checksums.
- Verify the selected download in both installers. Install on Windows with PowerShell and store app data under LocalAppData, with a user profile fallback.
- Resolve generated binaries from the project directory and use native path separators.
- **Adversarial-Target Shield v2 & Always-On MCP Quarantine (`anti_poison.blood`, `mcp.blood`, 50/50 tests)**:
  - Expanded `poison-scan` with full counter-poisoning coverage and a deterministic `shield_score` (0-100).
  - Wired always-on untrusted-output sanitization and quarantine framing directly into MCP `tools/call` and `resources/read`, enforcing a hard 64 KiB token-bomb cap and passive-evidence boundaries while leaving clean JSON payloads untouched.

## [4.3.0] - 2026-12-30

### Changed & Added
- **Blood `v0.0.28` Compatibility & Daily CI Tracking**: upgraded toolchain and lockfile to latest Blood (`v0.0.28`) and added a daily GitHub Actions `schedule` cron (`0 6 * * *`) + `workflow_dispatch` to continuously verify compatibility with every new Blood release.
- **BloodCraft Anything Brand & Pure-ASCII Shader Reaper Emblem**: updated brand mark to the detailed directional-ASCII Grim Reaper with crimson scythe, CRT phosphor shader, and iconic left-eye scar (`assets/logo-icon.png`), updated `assets/banner.png`, and simplified badges (`100% Blood Latest`, `MCP Ready`).
- **Version Sync**: synced CLI `doctor`, MCP `serverInfo`, and HTTP `/api/health` versions to `4.3.0`.

## [4.2.0] - 2026-12-30

### Added
- **Counter-Poisoning & BLA Defense (`anti_poison.blood`, 104 tools / 26 toolsets, 48/48 tests)**:
  - `anti_poison_scan` (`CLI: poison-scan`, Workbench `POISON SCAN` button) — detects and quarantines Counter-REA / BLA poisoning, indirect prompt injection, decoy metadata, and token-exhaustion traps before they enter an agent's context.

## [4.1.0] - 2026-12-30

### Added
- **Prebuilt Linux x86_64 Release Binary & Fast Installer (`install.sh`, `.github/workflows/ci.yml`)**:
  - `install.sh` now downloads the prebuilt `blood-craft-anything-linux-x86_64` binary from GitHub Releases and verifies `SHA256SUMS.txt` in ~2 seconds, with automatic fallback to source build on other platforms.
  - GitHub Actions CI automatically builds, verifies, and uploads `blood-craft-anything-linux-x86_64` + `SHA256SUMS.txt` on every `v*` tag push.
- **Live Dogfooding Demo Video (`assets/demo-dogfood.mp4`, updated `assets/promo.mp4` & `assets/promo.gif`)**: real captured outputs from `doctor`, `ui-audit https://blood-lang.org/`, `craft`, Blood Browser rendered output, and the Workbench UI.
- **Craft v2 — Live Native HTTP Server Runtime, SQL DDL & Oracle Diff (`craft_synth.blood`)**:
  - Synthesized Blood apps now ship as an **8-file** zero-dependency project including `server.blood` (`./<app> serve [port]` on pure `std.sys.Net`) serving `/` (WCAG-AA UI), `/api/health`, `/api/blueprint`, `/api/routes`, `/api/schema`, and every discovered target API route.
  - Added `sql-ddl` CLI command for discovered SQLite schemas and automatic `oracle_diff` verification (`oracle_status`) when crafting native binaries.

## [4.0.0] - 2026-12-30

### Added — The 103-Tool Pure-Blood Standalone Synthesis & Anti-Slop UI Milestone (103 tools / 26 toolsets, 47/47 tests, 0 FFI, 0 unsafe)
- **Pure-Blood Anti-Slop UI/UX Critic & WCAG 2.1 Design Token Synthesizer (`ui_craft_critic.blood`)**:
  - `ui_anti_slop_audit` (`CLI: ui-audit`) — deterministic static & live-URL UI/UX auditor inspired by `pbakaus/impeccable`, `vercel-labs/web-interface-guidelines`, and `dequelabs/axe-core`: detects AI-slop purple gradients, `innerHTML` XSS sinks, non-semantic `<div onclick>`, `transition: all`, missing `:focus-visible`, missing `prefers-reduced-motion`, missing `alt`/`lang`/`viewport`, and verifies WCAG 2.1 sRGB contrast ratios (`>= 4.5:1` AA). Self-audits Blood Craft Anything's own Workbench UI to **Grade A** on every `blood test`.
  - `ui_design_tokens` (`CLI: design-tokens`) — synthesizes WCAG-AA-verified semantic CSS tokens across 5 non-slop archetypes (`editorial-obsidian`, `swiss-paper`, `industrial-amber`, `clinical-slate`, `brutalist-mono`) with fluid `clamp()` typography, 4px/8px spacing, and automatic contrast-gated target accent adoption.
- **Standalone Craft-Anything-in-Blood Synthesis Engine (`craft_synth.blood`)**:
  - `craft_anything` (`CLI: craft <target_or_url> <out_dir> [project_name] [agent_cli]`) — unified end-to-end engine that studies any native binary, SQLite DB, web bundle, or live URL (via **Blood Browser**, zero Chromium), extracts CLI flags, env vars, API routes, SQL schemas, and design colors, generates a complete 7-file Blood project (`package.blood`, `blueprint.blood`, `ui.blood` powered by `ui_design_tokens`, `commands.blood`, `main.blood`, `SPEC.md`, `.gitignore`), runs `blood check`/`lint`/`test`/`build`, and verifies `checksec` + `reaproof` + `ui_craft_grade`.
- **Wire Codecs, Deobfuscation & Config Auditing (`wire_codecs_pro.blood`)**:
  - `wire_cbor_decode` (`CLI: cbor-decode`) via first-party `cbor` package.
  - `wire_msgpack_decode` (`CLI: msgpack-decode`) via first-party `msgpack` package.
  - `deobf_xor_bruteforce` (`CLI: xor-scan`) — single-byte XOR key brute-forcer (`0x01..0xFF`).
  - `deobf_base64_harvest` (`CLI: b64-harvest`) — embedded Base64 payload harvester & decoder.
  - `config_audit_manifest` (`CLI: config-audit`) via first-party `toml` & `yaml` packages (detects privileged containers, wildcard CORS, hardcoded secrets, cleartext URLs).
- **Crypto Forensics, Imphash, x86 ISA & TLS Auditing (`crypto_forensics.blood`)**:
  - `hash_multi_digest` (`CLI: hash-file`) — pure-Blood FIPS 180-4 SHA-256 + IEEE CRC32 + FNV-1a (zero OpenSSL).
  - `binary_imphash` (`CLI: imphash`) — deterministic ELF64/PE Import Fingerprint Hash.
  - `x86_isa_audit` (`CLI: isa-audit`) via first-party `binfmt.scan_x86_64` (AVX/VEX/BMI/FMA baseline check).
  - `tls_pinning_scan` (`CLI: tls-scan`) — detects TLS pinning & insecure verification bypasses.
- **Mobile & Apple Security (`mobile_apple_pro.blood`)**:
  - `android_apk_permissions` (`CLI: apk-perms`) using UTF-8 + `binfmt.find_utf16_strings` (dangerous permissions, `usesCleartextTraffic`, `debuggable`).
  - `apple_macho_entitlements` (`CLI: apple-entitlements`) — XML plist code-signing entitlement auditor.
  - `swift_demangle_scan` (`CLI: swift-symbols`) — Swift `$s`/`_$s` symbol scanner.
- **Web API & Blood Browser Pro (`web_api_pro.blood`)**:
  - `api_surface_discover` (`CLI: api-discover`) — REST `/api/`, GraphQL, WebSocket `wss://`, and S3/GCS/Azure/R2 cloud bucket discovery.
  - `web_blood_links` (`CLI: web-links`) & `web_blood_metadata` (`CLI: web-meta`) via **Blood Browser** (zero Chromium).
- **String Intelligence & One-Shot CI SARIF (`sarif_audit.blood`)**:
  - `binary_strings_stats` (`CLI: strings-stats`) — classifies CLI flags, env vars, URLs, paths, and secrets.
  - `core_sarif_export_file` (`CLI: sarif-audit`) — one-shot CI SARIF 2.1.0 generator combining YARA-lite + CWE sinks.

## [3.3.0] - 2026-12-30

### Added
- **First-Party `binfmt` Pure-Blood Forensics (`binfmt_forensics.blood`, zero FFI)**:
  - `native_dwarf_sources` (`CLI: dwarf-lines`) — DWARF `.debug_line` source-file & line-row extractor.
  - `native_pe_imports` (`CLI: pe-imports`) — Windows PE Import Address Table (DLL + Win32 API functions) extractor.
  - `archive_ar_list` (`CLI: ar-list`) — Unix static library `.a` archive member inspector.
- **Wire Protocols & `.git` Forensics (`wire_protocols.blood`)**:
  - `wire_protobuf_decode` (`CLI: proto-decode`) — schemaless Protobuf wire-format decoder.
  - `git_dotgit_forensics` (`CLI: git-forensics`) — pure-Blood `.git/HEAD`, remote URL leaked-token detection, and branch refs inspector (zero `git` subprocess).
- **Standalone Executive HTML Report (`report_html.blood`)**: XSS-escaped `blood-lang.org`-styled HTML report via `GET /api/report.html`, `EXPORT HTML` Workbench button, and `CLI: report-html`.
- Total: **83 tools across 23 toolsets**, **40/40 tests passing**, `0` lint, `0` dead, `0` unsafe.

## [3.2.0] - 2026-12-30

### Added
- **First-Party Pure-Blood Ecosystem Packages (`blood_std_power.blood`)**:
  - `doc_pdf_inspect` (`CLI: pdf-inspect`) powered by `blood pkg add pdf` (zero `poppler`/`pdftotext`).
  - `binary_graph_svg` (`CLI: graph-svg`) powered by `blood pkg add mermaid` — renders binary dependency graphs directly to vector **SVG** and terminal **ASCII** in pure Blood.
  - `regex_binary_scan` (`CLI: regex-scan`) powered by `blood pkg add regex` — non-backtracking DFA regex scanner over binary strings.
  - `web_jwt_inspect` (`CLI: jwt-inspect`) powered by `blood pkg add jwt` — RFC 7519 JWT protected header inspector.
- **ARM64 (AArch64) Pseudo-C Lifter (`arm64_lifter.blood`)**: pure-Blood 32-bit fixed-width instruction decoder & Pseudo-C lifter (`native_arm64_pseudo_c`, CLI `arm64-pseudo-c`).
- **Pure-Blood C++ & Rust Demangler (`demangle.blood`)**: decodes Itanium `_Z`/`_ZN...E` and Rust legacy symbols (`native_demangle`, CLI `demangle`), integrated directly into `native_re.extract_native_symbols`.
- **Unified Single-Pass Full Audit (`full_audit.blood`)**: combines triage, entropy heatmap, `checksec`, RWX/RPATH, YARA-lite, CWE attack surface, `reaproof`, and CycloneDX SBOM into one executive scorecard (`core_full_audit`, CLI `full-audit`).
- **Smart Stripped-Binary Disassembly**: `native_re.disassemble_function` falls back cleanly to ELF64 `.text` on stripped binaries.
- **GitHub Actions CI (`.github/workflows/ci.yml`) & One-Line Installer (`install.sh`)**.
- Total: **78 tools across 22 toolsets**, **37/37 tests passing**, `0` lint, `0` dead, `0` unsafe.

## [3.0.0] - 2026-12-30

### Added
- **Pure-Blood x86_64 Instruction Decoder & Pseudo-C Lifter (`pseudo_lifter.blood`)**: auto-locates ELF64 `.text`, decodes x86_64 instructions, counts basic blocks, and lifts readable Pseudo-C (`native_pseudo_c`, CLI `pseudo-c`) with zero external disassembler.
- **RIP-Relative String XREF & CWE Attack-Surface Mapper (`xref_surface.blood`)**: resolves `lea [rip+disp32]` string cross-references into `.rodata` (`native_string_xrefs`, CLI `xrefs`) and maps dangerous sinks across CWE-120/78/79/89/94/134/427 (`attack_surface_map`, CLI `attack-surface`).
- **Deep Archive, ELF RWX/RPATH & Pure SQLite3 Suite (`deep_formats.blood`)**: POSIX TAR & Linux initramfs CPIO parser with setuid/setgid alerts (`archive_tar_cpio`), ELF64 `PT_INTERP`/RWX/RPATH auditor (`elf_rwx_rpath_audit`), and zero-dependency SQLite3 Page-1 `CREATE TABLE` extractor (`sqlite_pure_schema`).
- **Multi-Target Workspace Batch Auditor (`batch_audit.blood`)**: scans entire directories with combined format triage, `checksec`, YARA-lite, attack-surface scoring, and `reaproof` (`workspace_batch_audit`, CLI `batch-audit`).
- **Binary Patch-Diff Engine (`binary_diff_v2.blood`)**: isolates exact patched byte hunks, computes similarity %, and diffs x86_64 prologue deltas (`binary_patch_diff`, CLI `patch-diff`).
- **Native Blood Browser Integration (`blood_browser.blood`, zero Chromium)**: live website Clean-Room Markdown (`web_blood_markdown`, CLI `web-md`), post-JS HTML + endpoint/design-token capture (`web_blood_html`, CLI `web-html`), and 20ms PNG screenshots (`web_blood_screenshot`, CLI `web-shot`) powered by [Blood Browser](https://github.com/context-dot-dev/blood-browser).
- **Workbench UI v3.0**: added `Decompile & XREF` category, live visual Entropy Heatmap bar chart, inline Pseudo-C viewer, `WEB MD`/`WEB HTML` actions, and `PATCH DIFF` button (**71 tools across 22 toolsets**, **33/33 tests passing**).

## [2.2.0] - 2026-12-30

### Added
- **Apple Design Awards UI Craft Pass (`ui_html.blood`)**:
  - Instant fuzzy-search **Command Palette (`Cmd+K` / `Ctrl+K`)** across all 60 tools, tabs, and workbench actions with full keyboard navigation (`ArrowUp`/`ArrowDown`/`Enter`/`Escape`).
  - **Segmented Tool Categories** (`Native`, `Managed & AI`, `Archives & Net`, `Security & Intel`) replacing crowded flat button rows for Apple HIG clarity and deference.
  - **Live Investigation Telemetry Strip** showing Targets, Evidence count, Cited Findings, and Enabled Toolsets at a glance.
  - **One-Click Copy Output** + accessible `aria-live="polite"` toast notifications and `prefers-reduced-motion` support.
  - Full `focus-visible` keyboard accessibility while preserving 45-degree chamfered geometry (`0px border-radius`), `blood-lang.org` crimson-obsidian palette, and zero `innerHTML`.
- **Repository Hygiene & Release Process**:
  - Added this full [CHANGELOG.md](CHANGELOG.md).
  - Added [.github/PULL_REQUEST_TEMPLATE.md](.github/PULL_REQUEST_TEMPLATE.md) with mandatory Blood quality gates checklist.

## [2.1.0] - 2026-12-30

### Added
- **Pure-Blood YARA-Lite Rule Engine (`yara_rules.blood`)**: 18 built-in packer, crypto, hardcoded-secret, network, and anti-analysis rules plus custom rule matching (`yara_rule_scan`, CLI `yara`).
- **CycloneDX 1.5 SBOM Generator (`sbom_supply.blood`)**: extracts ELF `NEEDED` libraries, Mach-O `LC_LOAD_DYLIB`, and binary library references into valid CycloneDX 1.5 JSON (`sbom_cyclonedx`, CLI `sbom`).
- **Sliding-Window Entropy Heatmap (`entropy_map.blood`)**: partitions binaries into up to 64 windows, classifies packed/encrypted vs code vs sparse regions, and renders an ASCII sparkline (`entropy_heatmap`, CLI `heatmap`).
- **`core_evidence_export`** tool for full durable investigation JSON snapshots (total: **60 tools across 19 toolsets**, 27/27 tests).
- Explicit **Blood Craft Anything vs Original Craft Anything** comparison section in `README.md`.

## [2.0.0] - 2026-12-30

### Added
- **Spec-Compliant MCP 2024-11-05 Server (`mcp.blood`)**: standard JSON-RPC 2.0 `result`/`error` envelopes, `initialize` capabilities, `ping`, `tools/list` with `inputSchema`, `tools/call` supporting raw JSON object `arguments` + `content`, `notifications/tools/list_changed`, and `evidence://` resources.
- **AI Model & Game Archive Parsers (`ai_game_formats.blood`)**: pure-Blood GGUF, HuggingFace Safetensors, Godot `.pck`, UnityFS AssetBundle, Unreal `.pak`, and Python `.pyc` (3.8–3.13) parsers.
- **Runtime Fingerprinter & SourceMap Inspector (`runtime_smap.blood`)**: detects Go, Rust, Blood, Swift, Bun SEA, Node SEA, PyInstaller, UPX, and Electron Fuses; parses JS Source Map v3 (`sourcesContent` leak check) and Apple Binary Plists (`bplist00`).
- **Pure-Blood ELF64 `checksec` & Certificate Inspector (`security_checksec.blood`)**: evaluates PIE, NX, Partial/Full RELRO, Stack Canary, and FORTIFY (`0..100`, Grade `A..F`) plus PEM/ASN.1 DER/Authenticode/Apple CodeSignature detection.
- **Blood-Lang Editorial Brand & Media**: vector emblem, hero banner, 4-stage workflow diagram, live Workbench UI screenshot, and promotional MP4/GIF.

## [1.0.0] - 2026-12-30

### Added
- **Pure-Blood Machine-Code Scanners (`disasm_native.blood`)**: x86_64 (`endbr64`, `push rbp; mov rbp, rsp`, `call rel32`, `syscall`, `ret`) and ARM64 (`stp x29, x30`, `bl`, `svc #0`, `ret`) scanners + Ghidra `analyzeHeadless` bridge.
- **Pure-Blood Network & Firmware Parsers (`pcap_net.blood`, `firmware_wasm.blood`, `dotnet_jvm.blood`)**: PCAP/PCAPNG flow & HTTP Host extractor, `binwalk`-style embedded container carver, deep WebAssembly Import/Export decoder, Java `.class` constant pool parser, and .NET CLR PE detector.
- **SARIF 2.1.0 Export (`evidence.blood`, `server.blood`)**: `core_report_sarif`, `GET /api/report.sarif`, and CLI `sarif`.
- **Build-in-Blood v2 (`builder.blood`)**: generates multi-module Blood projects (`package.blood`, `spec.blood`, `main.blood`, `SPEC.md`, `.gitignore`) and runs `blood check`, `blood lint`, `blood test`, `blood build`, `rebuild_check`, and `reaproof`.

## [0.5.0] - 2026-12-30

### Added
- **IOC & Crypto-Constant Extractor (`ioc_bridges.blood`)**: URLs, IPv4, emails, PEM headers, AES S-box, SHA-256 H0, 12-engine host PATH prober, and optional Rizin/Radare2 bridge.
- **Differential Oracle & Self-Hardening (`oracle_harden.blood`)**: `oracle_diff` and `reaproof_audit`.
- **HAR Attribution, Design Tokens & Binary Graph (`har_taste.blood`)**: `har_attribute`, `extract_taste`, and Mermaid `binary_graph`.

## [0.1.0] - 2026-12-30

### Added
- Initial pure-Blood L0–L6 architecture: evidence-first ledger (`evidence.blood`), magic-byte & entropy parser (`formats.blood`), Clean Room guard (`clean_room.blood`), ELF64/PE/Mach-O/DEX/ZIP/ASAR/SQLite/JS/hex analyzers, Build-in-Blood scaffolder, CLI, MCP stdio server, and loopback HTTP Workbench UI.
