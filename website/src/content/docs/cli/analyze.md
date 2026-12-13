---
title: omnideps analyze
description: Command-line reference for running architectural dependency analysis.
order: 1
---

# `omnideps analyze`

The `analyze` command is the core engine of Omnideps. It discovers source files across supported languages, parses their concrete syntax trees via Tree-sitter in parallel, performs cross-file reference resolution, and synthesizes architectural dependency graphs.

```bash
omnideps analyze <PATH> [OPTIONS]
```

---

## Arguments

* `<PATH>` *(required)*: Path to the target source file or project directory to analyze.

---

## Options & Flags

| Flag | Long Flag | Default | Description |
| :--- | :--- | :--- | :--- |
| `-o` | `--output <FILE>` | *None* | Output Cytoscape JSON file path for interactive graph rendering (e.g., `graph.json`). |
| | `--raw` | `false` | Exports the raw canonical `DependencyGraph` JSON. Saved as `raw_<output>` when `-o` is provided, or `raw_graph.json` in the current directory if `-o` is omitted. |
| `-c` | `--csv <FILE>` | *None* | Export entity summary counts (`total_modules,total_structured,total_free`) to a CSV file. |
| `-s` | `--summary` | `false` | Calculate and display analysis summary statistics (modules, structured types, free functions, resolved and unknown references) in the terminal. |
| `-d` | `--debug-refs` | `false` | Print detailed debug information for all references (both resolved and unresolved). |
| `-f` | `--failed-only` | `false` | Print debug information **only** for unresolved/failed references. |
| | `--config <FILE>` | *None* | Path to a custom `omnideps.json` configuration file defining architectural strategies. |
| `-h` | `--help` | | Print command help information. |

---

## Examples

### 1. Basic Analysis & Cytoscape Graph Export

Extract dependencies and save the Cytoscape.js graph:

```bash
omnideps analyze ./my-project -o output.json
```

This generates `output.json` as a flat Cytoscape.js elements array, ready to import into `omnideps serve` or any Cytoscape-compatible viewer.

### 2. Exporting Both Cytoscape and Raw Graphs

If you need the canonical `DependencyGraph` JSON alongside Cytoscape format:

```bash
omnideps analyze ./my-project -o graph.json --raw
```

This produces two files:
* `graph.json`: Cytoscape.js elements array.
* `raw_graph.json`: Canonical `DependencyGraph` structure (`nodes` and `edges` with formal `DependencyEdgeKind`).

### 3. Displaying Summary Statistics & CSV Export

```bash
omnideps analyze ./src -s -c summary.csv
```

Outputs a terminal summary:
```text
=== ANALYSIS CARTELLA ./src ===
Modules: 18
Structured types: 142
Free functions: 64
Resolved references: 1280
Unknown references: 14
```

And writes `summary.csv`:
```text
total_modules,total_structured,total_free
18,142,64
```

### 4. Debugging Unresolved References

To pinpoint missing symbols or dynamic references without noise:

```bash
omnideps analyze ./src --failed-only
```

### 5. Running with Custom Architectural Strategies

```bash
omnideps analyze ./src --config ./omnideps.json -o graph.json
```
