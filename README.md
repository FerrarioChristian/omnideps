# Omnideps

[![Language](https://img.shields.io/badge/Language-Rust%202024-orange.svg?style=flat-square&logo=rust)](https://www.rust-lang.org/)
[![Frontend](https://img.shields.io/badge/Frontend-SvelteKit%20%7C%20TailwindCSS-FF3E00.svg?style=flat-square&logo=svelte)](https://svelte.dev/)
[![Parser](https://img.shields.io/badge/Parser-Tree--sitter-4B8BBE.svg?style=flat-square)](https://tree-sitter.github.io/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=flat-square)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20macOS%20%7C%20Windows-lightgrey.svg?style=flat-square)]()
[![Status](https://img.shields.io/badge/Status-Completed%20%2F%20Master%20Thesis-success.svg?style=flat-square)]()

A high-performance, language-agnostic architectural dependency analyzer and visualizer based on **Tree-sitter**. Omnideps extracts structural and behavioral relationships across multiple programming languages (Rust, Java, Python, C, C++), translates concrete Abstract Syntax Trees (AST) into a unified Intermediate Representation (IR), resolves symbols and types, and produces interactive, queryable software architecture graphs.

Developed by **Christian Ferrario** as the core research and engineering artifact for his **Master's Degree Thesis in Computer Science** at the **University of Milano-Bicocca** (A.Y. 2024–2025).

---

## Key Features

- **Multi-Language AST Extraction:** Leverages official Tree-sitter grammars to parse Rust, Java, Python, C, and C++ source code with near-instantaneous parsing throughput.
- **Unified Intermediate Representation (IR):** Decouples language-specific syntax from dependency semantics by normalizing constructs (types, classes, functions, modules, traits, imports) into a common architectural schema.
- **Type & Symbol Resolution:** Performs intra-project reference resolution across translation units, distinguishing between structural dependencies (inheritance, composition) and behavioral dependencies (method calls, instantiations).
- **Single Standalone Executable:** Zero external runtime dependencies. The interactive SvelteKit web visualizer is pre-compiled and embedded directly inside the Rust binary using `rust-embed`.
- **Interactive Graph Visualizer:** Built-in local HTTP server powered by **Axum** and **Tokio** that automatically launches a Cytoscape.js canvas to inspect, filter, cluster, and traverse component graphs in real time.
- **Empirical Benchmarking Suite:** Automated ground-truth test harness to evaluate extraction accuracy, precision, recall, and false-positive rates against language edge cases.
- **Flexible Export Formats:** Outputs standard JSON graphs, Cytoscape-compatible structures, and aggregated CSV summary metrics.

---

## Architecture Overview

```mermaid
flowchart LR
    subgraph Source["Target Codebase"]
        C["C / C++"]
        J["Java"]
        P["Python"]
        R["Rust"]
    end

    subgraph Core["Omnideps Engine (Rust)"]
        TS["Tree-sitter Grammars"]
        IR["Language-Agnostic IR"]
        RES["Symbol & Type Resolver"]
        GRAPH["Dependency Graph Builder"]
    end

    subgraph Output["Interfaces & Exports"]
        CLI["CLI Outputs (JSON, CSV, Cyto)"]
        AXUM["Embedded Axum Server"]
        WEB["SvelteKit Visualizer (Cytoscape)"]
    end

    Source --> TS --> IR --> RES --> GRAPH
    GRAPH --> CLI
    GRAPH --> AXUM --> WEB
```

1. **Parser Layer:** Scans project directories and applies language-specific Tree-sitter parsers to generate concrete syntax trees.
2. **IR Normalization:** Maps language-specific constructs into generic architectural entities (`Component`, `Interface`, `Function`, `Module`) and relations (`Inherits`, `Implements`, `Calls`, `Imports`, `Instantiates`).
3. **Resolution Engine:** Resolves qualified and unqualified symbol references using lexical scoping, module paths, and type hierarchies.
4. **Server & Visualization Layer:** An embedded Axum web server serves the static SvelteKit UI from memory via `rust-embed`, establishing a zero-config visualization pipeline.

---

## Installation

### Quick Install (macOS & Linux)
End users do **not** need Node.js, npm, or the Rust toolchain installed:

```bash
curl -fsSL https://raw.githubusercontent.com/FerrarioChristian/omnideps/master/install.sh | bash
```

### Download Standalone Binary Manually
1. Download the latest pre-compiled binary for your operating system from the **[Releases](https://github.com/FerrarioChristian/omnideps/releases/latest)** page (`omnideps-macos-aarch64`, `omnideps-macos-x86_64`, `omnideps-linux-x86_64`, or `omnideps-windows-x86_64.exe`).
2. Rename and grant executable permissions (Linux / macOS):
   ```bash
   # Example for Apple Silicon macOS (substitute your downloaded filename)
   chmod +x omnideps-macos-aarch64
   xattr -d com.apple.quarantine omnideps-macos-aarch64 2>/dev/null || true
   sudo mv omnideps-macos-aarch64 /usr/local/bin/omnideps
   ```
3. Run `omnideps --version` or `omnideps --help` to verify the installation.

---

## CLI Usage & Commands

Omnideps follows modern CLI conventions with dedicated subcommands:

### 1. Analyze a Codebase
Extract the architectural dependency graph from a target directory or file:

```bash
omnideps analyze /path/to/target/project -o output_graph.json
```

**Common Flags:**
- `-o, --output <FILE>`: Save the dependency graph in Cytoscape.js JSON format.
- `--raw`: Also export the canonical raw `DependencyGraph` JSON (`raw_<output>`, or `raw_graph.json` when `-o` is omitted).
- `-c, --csv <FILE>`: Export entity summary counts (`total_modules,total_structured,total_free`) to a CSV file.
- `-s, --summary`: Print high-level analysis summary metrics to the terminal.
- `--config <FILE>`: Provide a custom `omnideps.json` configuration file defining language strategies.
- `-d, --debug-refs` / `-f, --failed-only`: Print tracing for all references or only unresolved references.

### 2. Interactive Web Visualizer
Start the embedded web server to explore graphs interactively:

```bash
# Bind to loopback and automatically open your default browser
omnideps serve --host 127.0.0.1

# Or run headless/container-friendly on 0.0.0.0:3000 (default)
omnideps serve --port 3000
```

Supports `--host <HOST>` (or `HOST` env var, default `0.0.0.0`) and `-p, --port <PORT>` (default `3000`). The browser opens automatically when bound to a loopback address (`127.0.0.1` / `::1`).

### 3. Benchmarking Suite
Evaluate extraction accuracy against curated ground-truth benchmarks:

```bash
# Run a specific benchmark suite
omnideps benchmark run tests/benchmarks/benchmark-java -o ./results

# Run all benchmarks from the repository root and append metrics to results.csv
omnideps benchmark all -o ./results
```

### 4. Configuration Management
Generate a starter configuration file with customizable rules and parsing strategies:

```bash
omnideps config init
```
This produces an `omnideps.json` file in the current working directory.

### 5. Cytoscape Graph Converter
Convert an existing standard Omnideps JSON output into Cytoscape.js format:

```bash
omnideps export-cyto input.json cytoscape_graph.json
```

---

## Building from Source

To compile Omnideps from source, ensure you have **Rust 1.85+** (Edition 2024 support), **Node.js 20+**, and a C compiler toolchain (`gcc`/`clang`) for Tree-sitter grammars.

1. **Clone the repository:**
   ```bash
   git clone https://github.com/FerrarioChristian/omnideps.git
   cd omnideps
   ```

2. **Build the SvelteKit Frontend:**
   The frontend build artifacts must be generated before building Rust so `rust-embed` can bundle them:
   ```bash
   cd visualizer-svelte
   npm install
   npm run build
   cd ..
   ```

3. **Build the Rust Binary:**
   ```bash
   cargo build --release
   ```
   The optimized executable will be located at `target/release/omnideps`.

4. **Run Test Suites:**
   ```bash
   cargo test
   ```

---

## Tech Stack

- **Core Engine:** Rust (2024 edition), `tokio`, `axum`, `clap`, `serde`, `rayon`.
- **Parsing:** `tree-sitter` with grammar bindings for C, C++, Java, Python, and Rust.
- **Embedded Web UI:** SvelteKit, Tailwind CSS, Cytoscape.js, `rust-embed`.
- **Packaging & CI/CD:** GitHub Actions multi-platform matrix build (Linux, macOS Apple Silicon / Intel, Windows).

---

## Academic Context & Attribution

This software was designed and developed as part of Christian Ferrario's Master's Degree Thesis:
- **Title:** *A Language Agnostic Framework for Dependency Extraction*
- **Institution:** Università degli Studi di Milano-Bicocca — Department of Informatics, Systems and Communication (DISCo)
- **Academic Year:** 2024–2025

The complete academic thesis dissertation is available in the companion repository [master-thesis](../master-thesis).

---

## License

This project is licensed under the [MIT License](LICENSE).
