---
title: omnideps benchmark
description: Verify extraction and resolution accuracy against curated ground-truth benchmark suites.
order: 4
---

# `omnideps benchmark`

Omnideps includes a built-in empirical evaluation harness to verify extracted nodes and dependency edges against curated ground-truth test suites (`test.yml` manifests).

```bash
omnideps benchmark <SUBCOMMAND> [OPTIONS]
```

---

## Subcommands

### 1. `omnideps benchmark run`

Runs a benchmark against a single test directory containing a `test.yml` ground-truth specification and a `src/` source tree:

```bash
omnideps benchmark run <TESTDIR> [OPTIONS]
```

#### Arguments & Options
* `<TESTDIR>` *(required)*: Path to the benchmark directory (e.g., `tests/benchmarks/benchmark-java`).
* `-o, --output <DIR>`: Directory to save generated reports (defaults to `<TESTDIR>`).
* `-c, --config <FILE>`: Path to a custom `omnideps.json` configuration file.

#### Generated Reports
Generates two artifact files in the target output directory:
* `report.md`: Human-readable Markdown evaluation table listing every expected node and edge, plus the final summary (`Total`, `Found`, `Not Found`, `Error Rate`).
* `report.json`: Machine-readable `TestReport` JSON containing per-node and per-edge verification records.

```text
Analyzing test directory: tests/benchmarks/benchmark-java
Markdown report saved to tests/benchmarks/benchmark-java/report.md
JSON report saved to tests/benchmarks/benchmark-java/report.json
Statistiche nodi: Trovati 0, Non Trovati 0, Totali 0
Statistiche archi: Trovati 46, Non Trovati 0, Totali 46
```

---

### 2. `omnideps benchmark all`

Discovers and runs every `benchmark-*` suite under `tests/benchmarks/` in a single pass and appends a timestamped summary row to `results.csv`:

```bash
omnideps benchmark all [OPTIONS]
```

<div class="rounded-lg border bg-muted/30 p-4 text-sm my-4">
  <strong>Note:</strong> From the CLI, <code>omnideps benchmark all</code> looks for <code>tests/benchmarks/</code> relative to your current working directory (i.e., run it from a cloned Omnideps repository). If you installed only the standalone binary, you can run all built-in benchmarks from any directory via the <strong>Reports</strong> tab inside <code>omnideps serve</code>.
</div>

#### Options
* `-o, --output <DIR>`: Destination directory for per-language report folders and `results.csv` (defaults to `tests/benchmarks`).
* `-c, --config <FILE>`: Custom configuration file path.

#### Output (`results.csv`)
Appends a Unix-timestamped row tracking `found/total` counts for every language suite:

```text
Timestamp,c Nodes,c Edges,cpp Nodes,cpp Edges,java Nodes,java Edges,python Nodes,python Edges,rust Nodes,rust Edges
1734030000,0/0,24/24,0/0,30/30,0/0,46/46,0/0,28/28,0/0,32/32
```
