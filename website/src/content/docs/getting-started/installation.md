---
title: Installation
description: How to install Omnideps via pre-compiled standalone binaries, installer script, or build from source.
order: 1
---

# Installing Omnideps

Omnideps is distributed as a **single standalone binary**. The web visualizer is pre-compiled and embedded directly inside the Rust executable, meaning **end users do not need to install Node.js, Python, or Rust** to run it.

---

## 1. Quick Install (macOS & Linux)

Run the installer script to automatically detect your OS and CPU architecture, download the matching binary from the latest GitHub Release, and place `omnideps` in your `PATH`:

```bash
curl -fsSL https://raw.githubusercontent.com/FerrarioChristian/omnideps/master/install.sh | bash
```

You can override the target directory with `OMNIDEPS_INSTALL_DIR` (defaults to `/usr/local/bin` if writable, otherwise `~/.local/bin`):

```bash
curl -fsSL https://raw.githubusercontent.com/FerrarioChristian/omnideps/master/install.sh | OMNIDEPS_INSTALL_DIR="$HOME/.local/bin" bash
```

---

## 2. Direct Binary Downloads

Download the pre-compiled executable for your platform from [GitHub Releases](https://github.com/FerrarioChristian/omnideps/releases/latest):

<div class="not-prose my-6 grid gap-4 sm:grid-cols-3">
  <div class="rounded-lg border bg-card p-4">
    <div class="text-xs uppercase tracking-wider text-muted-foreground font-semibold">macOS</div>
    <div class="text-sm font-semibold mt-1">Standalone Binary</div>
    <div class="mt-3 flex flex-col gap-1.5 text-xs">
      <a href="https://github.com/FerrarioChristian/omnideps/releases/latest/download/omnideps-macos-aarch64" class="underline hover:text-foreground font-medium">Apple Silicon (arm64) ↓</a>
      <a href="https://github.com/FerrarioChristian/omnideps/releases/latest/download/omnideps-macos-x86_64" class="underline hover:text-foreground font-medium">Intel (x86_64) ↓</a>
    </div>
  </div>
  <div class="rounded-lg border bg-card p-4">
    <div class="text-xs uppercase tracking-wider text-muted-foreground font-semibold">Linux</div>
    <div class="text-sm font-semibold mt-1">Standalone ELF</div>
    <div class="mt-3 flex flex-col gap-1.5 text-xs">
      <a href="https://github.com/FerrarioChristian/omnideps/releases/latest/download/omnideps-linux-x86_64" class="underline hover:text-foreground font-medium">Linux x86_64 Binary ↓</a>
    </div>
  </div>
  <div class="rounded-lg border bg-card p-4">
    <div class="text-xs uppercase tracking-wider text-muted-foreground font-semibold">Windows</div>
    <div class="text-sm font-semibold mt-1">Executable</div>
    <div class="mt-3 flex flex-col gap-1.5 text-xs">
      <a href="https://github.com/FerrarioChristian/omnideps/releases/latest/download/omnideps-windows-x86_64.exe" class="underline hover:text-foreground font-medium">Windows x64 (.exe) ↓</a>
    </div>
  </div>
</div>

### Manual Setup

#### macOS (Apple Silicon / Intel)

```bash
# Replace aarch64 with x86_64 on Intel Macs
chmod +x omnideps-macos-aarch64
xattr -d com.apple.quarantine omnideps-macos-aarch64 2>/dev/null || true
sudo mv omnideps-macos-aarch64 /usr/local/bin/omnideps
```

#### Linux (x86_64)

```bash
chmod +x omnideps-linux-x86_64
sudo mv omnideps-linux-x86_64 /usr/local/bin/omnideps
```

#### Windows (PowerShell)

```shell
# Move the downloaded binary into a folder on your PATH and rename it to omnideps.exe
Move-Item .\omnideps-windows-x86_64.exe "$env:LOCALAPPDATA\Microsoft\WindowsApps\omnideps.exe"
```

### Verify Installation

```bash
omnideps --version
omnideps --help
```

---

## 3. Building from Source

If you want to contribute, run on an unsupported architecture (e.g., Linux `aarch64`), or build from source, you will need **Rust** and **Node.js**.

### Prerequisites

* **Rust 1.85+** (required for Rust Edition 2024 in `Cargo.toml`)
* **Node.js 20+** and `npm` (required to compile the embedded SvelteKit visualizer)
* A C compiler toolchain (`gcc` / `clang`) for compiling the Tree-sitter grammars

### Build Instructions

```bash
# 1. Clone the repository
git clone https://github.com/FerrarioChristian/omnideps.git
cd omnideps

# 2. Build the embedded SvelteKit visualizer first (rust-embed bundles visualizer-svelte/build/)
cd visualizer-svelte
npm ci
npm run build
cd ..

# 3. Compile the standalone Rust binary
cargo build --release

# The compiled binary is located at ./target/release/omnideps
./target/release/omnideps --version
```
