<p align="center">
  <img src="assets/logo-icon.png" width="112" height="112" alt="Blood Craft Anything emblem: a crimson blood-drop binary crest on a 45-degree chamfered obsidian tile" />
</p>

<h1 align="center">Blood Craft Anything</h1>

<p align="center">
  <b>See how any binary, package, firmware, game or AI model works, then rebuild your own version natively in Blood; an open-source, clean-room reverse-engineering engine in pure Blood.</b><br>
  Point it at a target, record evidence-backed findings with mandatory citations,<br>
  scaffold and compile a native Blood reconstruction, and verify parity and hardening automatically.
</p>

<p align="center">
  <img alt="100% Blood" src="https://img.shields.io/badge/100%25-Blood%20v0.0.26-DC1F3A?style=flat-square">
  <img alt="83 MCP + CLI Tools" src="https://img.shields.io/badge/tools-83%20MCP%20%2B%20CLI-090909?style=flat-square&labelColor=80031F">
  <img alt="MCP 2024-11-05" src="https://img.shields.io/badge/MCP-2024--11--05-163020?style=flat-square&color=2E8B57">
  <img alt="Checksec Grade A" src="https://img.shields.io/badge/checksec-Grade%20A%20(100)-2E8B57?style=flat-square">
  <img alt="Zero Unsafe" src="https://img.shields.io/badge/unsafe-0%20blocks-3a3a3a?style=flat-square">
  <img alt="License: Apache-2.0" src="https://img.shields.io/badge/license-Apache--2.0-3a3a3a?style=flat-square">
</p>

<p align="center">
  <a href="#vs-craft-anything"><b>vs Craft Anything</b></a> ·
  <a href="#how-it-works">How it works</a> ·
  <a href="#clean-room-or-deep">Clean room or Deep</a> ·
  <a href="#built-for-agents">Built for agents</a> ·
  <a href="#under-the-hood">Under the hood</a> ·
  <a href="#get-started">Get started</a> ·
  <a href="CHANGELOG.md">Changelog</a> ·
  <a href="#status">Status</a>
</p>

<br>

<p align="center">
  <img src="assets/promo.gif" alt="Blood Craft Anything promotional walkthrough: hero overview, 4-stage Clean Room pipeline, and live Blood-styled Workbench UI" width="100%">
  <br>
  <sub><b>Blood Craft Anything v3.0.0:</b> Study any target, lift x86_64 to Pseudo-C, map CWEs &amp; XREFs, rebuild natively in Blood, and verify parity &amp; hardening. (<a href="assets/promo.mp4">Download MP4</a>)</sub>
</p>

<br>

<table>
  <tr>
    <td width="25%" valign="top">
      <h3>Study anything</h3>
      Binaries, mobile apps, firmware, game archives, packet captures and AI models: 100% pure-Blood static parsers reveal how they are built, with explicit byte coverage behind every answer.
    </td>
    <td width="25%" valign="top">
      <h3>Rebuild in Blood</h3>
      <code>build-blood</code> and <code>pipeline</code> generate a clean, multi-module Blood project (<code>package.blood</code>, <code>spec.blood</code>, <code>main.blood</code>, <code>SPEC.md</code>), optionally drive Claude, Codex or Grok, and compile to a single zero-GC native binary.
    </td>
    <td width="25%" valign="top">
      <h3>Checked, not guessed</h3>
      Every finding requires an <code>ev-*</code> citation and typed <code>ClaimKind</code>. Rebuilds are automatically verified with <code>blood check</code>, <code>blood lint</code>, <code>blood test</code>, differential <code>oracle_diff</code>, <code>checksec</code> and <code>reaproof</code>.
    </td>
    <td width="25%" valign="top">
      <h3>Agent-ready MCP</h3>
      83 tools across 23 dynamic toolsets, each one both a CLI subcommand and a spec-compliant <b>MCP 2024-11-05</b> tool with JSON Schema, object arguments, and <code>evidence://</code> resources.
    </td>
  </tr>
</table>

<br>

<a id="vs-craft-anything"></a>
## Blood Craft Anything vs Original Craft Anything

Blood Craft Anything is inspired by [Craft Anything](https://github.com/storytold/craft-anything), but built from scratch in [Blood](https://blood-lang.org/) with a different engineering philosophy: **zero-dependency speed, built-in binary security/CI standards, and native Blood reconstruction**.

| **Capability** | **Original Craft Anything (Rust)** | **Blood Craft Anything v3.0.0 (Blood)** |
|---|---|---|
| **Language & Runtime** | ~320k LOC Rust + `egui`/`wgpu` desktop GUI | ~5.8k LOC pure Blood (`v0.0.26`), **single 1.9 MB ELF64 binary**, `0` GC, `0` unsafe, typed `needs`/`provide` effects |
| **Build & Test Loop** | Heavy multi-crate Cargo workspace | Instant incremental `blood check` / `blood lint` (`0` warnings) / `blood lint --dead` (`0` dead) / `blood test` (32/32) |
| **Pure-Blood Decompile & XREF** | Rust disasm + pseudo-C crate | Pure-Blood **x86_64 linear-sweep decoder & Pseudo-C lifter** (`pseudo-c`) + **RIP-relative `lea [rip+disp32]` string XREF resolver** (`xrefs`) |
| **Built-in Binary Security (`checksec`)** | Not built-in | Pure-Blood ELF64 **`checksec`** (PIE, NX, Partial/Full RELRO, Stack Canary, FORTIFY), **ELF RWX/RPATH hijack audit**, **CWE Attack-Surface Mapper**, and PEM/DER/Authenticode/Apple CodeSign detector |
| **Signature / Threat Rule Engine** | Raw byte search only | Pure-Blood **YARA-lite rule engine** (`yara_rule_scan`: 18 built-in packer/crypto/secret/anti-analysis rules + custom rule matching) |
| **Supply Chain & CI Standards** | Markdown reports | **SARIF 2.1.0** (`GET /api/report.sarif`, `sarif`) + **CycloneDX 1.5 SBOM** (`sbom`) + **Sliding-window Entropy Heatmap** (`heatmap`) + **Batch Workspace Auditor** (`batch-audit`) + **Binary Patch-Diff** (`patch-diff`) |
| **Leak & Hardening Grader** | `rebuild_check` | `rebuild_check` + **`reaproof`** leak grader (`0..100`, `A..F`) + live differential **`oracle_diff`** (stdout/stderr/exit/latency) |
| **Epistemic Gating** | Freeform notes & evidence | Strict typed `ClaimKind` (`Observed` / `Derived` / `Inferred`) — findings without a valid `ev-*` citation are rejected at runtime |
| **Reconstruction Target** | Generates apps in arbitrary external stacks | **Build-in-Blood v2**: scaffolds multi-module Blood (`package.blood`, `spec.blood`, `main.blood`, `SPEC.md`), auto-runs `blood check`/`lint`/`test`/`build` + `reaproof` |
| **UI & Delivery** | Native desktop app (`egui`, macOS/Win/Linux) | Zero-install local **Workbench UI** (`127.0.0.1:4174`, Apple HIG + `⌘K` Command Palette + live Entropy Heatmap & Pseudo-C viewer + `blood-lang.org` crimson-obsidian theme, zero `innerHTML`) + CLI + drop-in **MCP 2024-11-05** |
| **First-Party Blood Packages** | Rust crates + external tools | Powered by pure-Blood first-party packages (`binfmt` DWARF/PE IAT/AR, `pdf`, `mermaid` SVG/ASCII renderer, non-backtracking `regex` DFA, RFC 7519 `jwt`, `http`) + `blood-browser` — zero FFI, zero Chromium, zero `readelf`/`nm`/`objdump`/`sqlite3` |
| **Live Website Inspection** | Chromium / Playwright | Native **[Blood Browser](https://github.com/context-dot-dev/blood-browser)** integration (`web-md`, `web-html`, `web-shot`) — 100% Blood, **zero Chromium**, 20ms screenshots, 34x less RAM |
| **Where Original Craft Anything is Larger** | 300+ tools including desktop GUI workflows, Unity/Unreal GUI project drivers, native OS installers | Focused 71-tool static/decompile/web/CLI/MCP/security powerhouse designed to compile in seconds and run anywhere with zero Chromium and zero desktop dependencies |

<br>

## How it works

Point Blood Craft Anything at a target and run the four-stage clean-room pipeline from the CLI, the local Workbench UI, or any MCP-compatible coding agent:

1. **Study:** inspect the original with zero-dependency Blood parsers (ELF64, PE32+, Mach-O 64, x86_64/ARM64 machine code, WASM, DEX, Java `.class`, .NET CLR, Python `.pyc`, GGUF/Safetensors, Godot/Unity/Unreal, PCAP/PCAPNG, Electron ASAR, SQLite3, firmware carving).
2. **Evidence:** record durable `Brief`, `Plan`, `Hypotheses`, `Findings` (strictly gated on `ev-*` evidence records), `Unknowns`, and export Markdown or **SARIF 2.1.0** for CI/GitHub Code Scanning.
3. **Build in Blood:** scaffold a clean-room multi-module Blood project with `SPEC.md`, optionally invoke `claude`, `codex`, or `grok` to expand the implementation, and compile natively.
4. **Verify:** score feature parity (`rebuild_check`), diff live execution stdout/stderr/exit/latency (`oracle_diff`), audit ELF64 hardening (`checksec`), and grade secret/debug-path hygiene (`reaproof`).

<p align="center">
  <img src="assets/workflow-showcase.png" alt="Four-stage Clean Room pipeline: 01 Study, 02 Evidence, 03 Build in Blood, 04 Verify" width="100%">
  <br>
  <sub><b>Four verified stages:</b> Study → Evidence → Build in Blood → Verify.</sub>
</p>

## Clean room or Deep

- **Clean room** (default): refuses reading target internals until explicitly unlocked. Tools that inspect target bytes return `403 clean_room` and explain how to enable Deep mode. Strict `--read-root` and `--write-root` path containment prevents agents from escaping your authorized workspace.
- **Deep** (`--deep` or toggle in the Workbench sidebar): unlocks all 56 inspection, carving, disassembly, checksec, oracle, and Build-in-Blood tools for authorized local analysis.

<p align="center">
  <img src="assets/workbench-ui.png" alt="Blood Craft Anything local Workbench UI: obsidian and crimson design inspired by blood-lang.org with 45-degree chamfered panels and quick-action triage tools" width="100%">
  <br>
  <sub><b>Local Workbench UI (<code>http://127.0.0.1:4174</code>):</b> zero <code>innerHTML</code>, loopback host/origin guards, <code>Ctrl+1..5</code> navigation, Markdown &amp; SARIF 2.1.0 export.</sub>
</p>

## Built for agents

Every tool is simultaneously a CLI subcommand, an HTTP Workbench action, and a spec-compliant **MCP 2024-11-05** stdio tool. Drop Blood Craft Anything straight into Claude Code, Codex, Cursor, or Antigravity:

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

```sh
blood-craft-anything doctor                                   # check version, 56 tools, and host RE engines
blood-craft-anything mcp --deep --all-tools                   # serve MCP 2024-11-05 over stdio
blood-craft-anything pipeline ./target ./rebuilt-in-blood     # study -> scaffold -> check/lint/test/build -> reaproof
```

## Under the hood

A single **1.8 MB native ELF64 binary** written in [Blood v0.0.26](https://blood-lang.org/) (`0` garbage collector, `0` unsafe blocks, `0` lint warnings, `0` dead code, **Checksec Grade A: PIE + NX + Full RELRO + Stack Canary + FORTIFY**).

| Layer | Modules | Capabilities |
|---|---|---|
| **L0 Core & Formats** | `evidence.blood`, `formats.blood` | Evidence ledger (`Observed`/`Derived`/`Inferred`, mandatory `ev-*` citations), atomic JSON persistence, Markdown & **SARIF 2.1.0**, magic-byte detection, milli-bit Shannon entropy, FNV-1a fingerprinting |
| **L1 Native & Machine Code** | `native_re.blood`, `disasm_native.blood`, `pe_macho.blood`, `hex_search.blood` | ELF64 section/entropy parser, Windows PE32/PE32+, Apple Mach-O 64, pure-Blood **x86_64** & **ARM64** prologue/call/syscall scanners, `nm -C`, `objdump -d -C`, Ghidra/Rizin bridges, hex dump & wildcard byte search |
| **L1 Managed, Mobile & AI** | `dex_mobile.blood`, `dotnet_jvm.blood`, `ai_game_formats.blood`, `runtime_smap.blood` | Android `.dex`, Java `.class`, .NET CLR, Python `.pyc`, **GGUF & Safetensors** AI models, **Godot `.pck` / UnityFS / Unreal `.pak`**, Go/Rust/Blood/Swift/Bun/Node-SEA/PyInstaller/UPX/Electron Fuses fingerprinter, JS SourceMap v3, Apple `bplist00` |
| **L1 Archives, Web & Net** | `archives_db.blood`, `js_web.blood`, `firmware_wasm.blood`, `pcap_net.blood`, `har_taste.blood`, `ioc_bridges.blood`, `yara_rules.blood`, `sbom_supply.blood`, `entropy_map.blood` | ZIP/APK/JAR, Electron `.asar`, read-only SQLite3, JS/IPC scanner, `binwalk`-style firmware carver, WASM Import/Export decoder, **PCAP/PCAPNG**, `.har` URL attribution, `extract-taste`, Mermaid dependency graph, IOC & crypto constants, **YARA-lite rule engine**, **CycloneDX 1.5 SBOM**, **Entropy Heatmap** |
| **L2 Security & Oracle** | `clean_room.blood`, `oracle_harden.blood`, `security_checksec.blood` | Default-on Clean Room + `--read-root` boundary, differential `oracle_diff`, `reaproof` leak grader, pure-Blood ELF64 **`checksec`**, PEM/DER/Authenticode/Apple CodeSign detector |
| **L3–L6 Builder, MCP & UI** | `builder.blood`, `engine.blood`, `mcp.blood`, `server.blood`, `ui_html.blood`, `main.blood` | Multi-module **Build-in-Blood v2**, 56-tool unified registry across 18 toolsets, MCP 2024-11-05 stdio server, hardened loopback Workbench UI, full CLI |

## Get started

One-line installer (installs Blood if needed and builds natively into `~/.local/bin/blood-craft-anything`):

```sh
curl -fsSL https://raw.githubusercontent.com/forgoneops/blood-craft-anything/main/install.sh | sh
```

Or build manually (requires [Blood](https://blood-lang.org/) **v0.0.26**):

```sh
git clone https://github.com/forgoneops/blood-craft-anything && cd blood-craft-anything
blood pkg lock
blood check && blood lint && blood lint --dead --entry blood_craft_anything.main && blood test
blood build -o blood-craft-anything
```

Run reverse-engineering and reconstruction commands directly:

```sh
./blood-craft-anything doctor
./blood-craft-anything checksec ./blood-craft-anything
./blood-craft-anything runtime ./blood-craft-anything
./blood-craft-anything x86-scan /path/to/elf64
./blood-craft-anything ai-model /path/to/model.gguf
./blood-craft-anything game-archive /path/to/game.pck
./blood-craft-anything carve /path/to/firmware.bin
./blood-craft-anything pcap /path/to/capture.pcap
./blood-craft-anything yara /path/to/binary
./blood-craft-anything sbom /path/to/elf64
./blood-craft-anything heatmap /path/to/binary
./blood-craft-anything sarif --data-dir ~/.local/share/blood-craft-anything
./blood-craft-anything serve --port 4174
```

## Status

> [!IMPORTANT]
> **Release `v3.3.0` (verified on Linux x86_64):**
> - **40/40 unit & integration tests passing**, `0` lint findings, `0` dead definitions, `0` unsafe blocks.
> - **83 tools across 23 toolsets** exposed uniformly over CLI, MCP 2024-11-05 stdio, and the Apple HIG Workbench UI (`⌘K` Command Palette), powered by first-party pure-Blood packages (`binfmt`, `pdf`, `mermaid`, `regex`, `jwt`, `http`) and native **[Blood Browser](https://github.com/context-dot-dev/blood-browser)** (zero Chromium).
> - Inspired by [Craft Anything](https://github.com/storytold/craft-anything) and built natively in [Blood](https://blood-lang.org/).

## Credits & Built With

Blood Craft Anything stands on the shoulders of awesome open-source work:

- **[Craft Anything](https://github.com/storytold/craft-anything)** by **ArtCraft / Storytold** — original inspiration for the Clean Room boundary, evidence-first investigation model, and Study → Build → Check workflow.
- **[Blood](https://blood-lang.org/)** ([`anomalyco/blood`](https://github.com/anomalyco/blood)) by **Anomaly** — the Blood programming language, compiler, design aesthetic (`blood-lang.org`), and official first-party pure-Blood packages used directly in this repository (`binfmt`, `http`, `pdf`, `mermaid`, `regex`, `jwt`, `color`, `xml`).
- **[Blood Browser](https://github.com/context-dot-dev/blood-browser)** by **Context.dev (`context-dot-dev`)** — the 26 MB zero-Chromium headless browser written from scratch in Blood powering `web-md`, `web-html`, and `web-shot`.
- **Optional external RE bridges** (probed on host `PATH` when installed by the user): [Ghidra](https://github.com/NationalSecurityAgency/ghidra) (`analyzeHeadless`) and [Rizin](https://github.com/rizinorg/rizin) / [Radare2](https://github.com/radareorg/radare2).

## License

Apache License 2.0 — see [LICENSE](LICENSE).
