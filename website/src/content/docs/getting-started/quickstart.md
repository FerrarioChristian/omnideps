---
title: Quickstart
description: Analyze a codebase and launch the visualizer in under 5 minutes.
order: 2
---

# 5-Minute Quickstart

Follow this guide to run your first architectural analysis and explore the resulting dependency graph — or try the [Online Playground](/demo) directly in your browser without installing anything.

---

## Step 1: Run an Analysis

Point Omnideps at any repository, directory, or single source file containing Java, Rust, Python, C, or C++ code:

```bash
omnideps analyze ./path-to-my-project --output dependencies.json --summary
```

Omnideps will:
1. Discover all source files matching supported extensions.
2. Parse concrete syntax trees in parallel using official Tree-sitter grammars.
3. Extract entities (modules, classes, structs, interfaces, traits, functions, fields) into a canonical IR.
4. Resolve cross-file types, scopes, inheritance hierarchies, and call targets.
5. Save the Cytoscape-formatted graph to `dependencies.json` (pass `--raw` to also write the canonical graph to `raw_dependencies.json`) and print summary metrics to your terminal.

---

## Step 2: Launch the Web Visualizer

To explore graphs interactively in your browser:

```bash
omnideps serve --host 127.0.0.1
```

This starts the embedded Axum server at `http://localhost:3000` and automatically opens your default browser.

<div class="rounded-lg border bg-muted/30 p-4 text-sm my-4">
  <strong>Note:</strong> Running <code>omnideps serve</code> without <code>--host</code> binds to <code>0.0.0.0:3000</code> (container/headless-friendly mode) and does not auto-launch a browser window — simply open <code>http://localhost:3000</code> manually. Pass <code>--port 8080</code> if port 3000 is already in use.
</div>

Inside the web visualizer you can:
* Switch to **Custom Analysis** to analyze a local directory, paste an ad-hoc code snippet, or import a generated `dependencies.json` file.
* Filter the graph by **structural** (`IsA`, `Implements`, `UsesFieldType`, `Imports`, …) and **behavioral** (`Calls`, `Instantiates`, `AccessesField`) edge kinds or entity categories.
* Click any node to dim unrelated context and inspect its resolved **In-Degree** and **Out-Degree** edges in the right-hand sidebar.
* Open the **Reports** tab to run built-in empirical accuracy benchmarks directly in the browser.

---

## Step 3: Export CSV Summary Metrics

For quantitative reporting or spreadsheets, export the high-level entity summary to CSV:

```bash
omnideps analyze ./path-to-my-project -o deps.json -c report.csv
```

This writes `report.csv` with total module, structured type, and free function counts (`total_modules,total_structured,total_free`).
