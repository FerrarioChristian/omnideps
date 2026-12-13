---
title: omnideps export-cyto
description: Convert canonical DependencyGraph JSON files into Cytoscape.js format.
order: 6
---

# `omnideps export-cyto`

The `export-cyto` command converts a previously generated canonical `DependencyGraph` JSON file into a flat Cytoscape.js elements array.

```bash
omnideps export-cyto <INPUT_FILE> <OUTPUT_FILE>
```

---

## When to Use

When running `omnideps analyze ./project -o graph.json --raw`, Omnideps outputs:
1. `graph.json`: Cytoscape.js elements array.
2. `raw_graph.json`: Canonical `DependencyGraph` containing full IR `nodes` and `edges` with formal `DependencyEdgeKind`.

If you later filter, transform, or merge a `raw_graph.json` programmatically and want to convert it back into a file ready for Cytoscape.js (or for importing into `omnideps serve` → **Custom Analysis** → **Import JSON**), use `export-cyto`:

```bash
omnideps export-cyto raw_graph.json web_cytoscape.json
```

---

## Output Schema

`export-cyto` (and `omnideps analyze -o`) emits a flat JSON array of Cytoscape elements using `::`-delimited qualified IDs, `parent` links for compound module/type nesting, and edge `label` values matching `DependencyEdgeKind`:

```json
[
  {
    "data": {
      "id": "demo",
      "label": "demo",
      "type": "Module"
    }
  },
  {
    "data": {
      "id": "demo::Engine",
      "label": "Engine",
      "type": "Class",
      "parent": "demo"
    }
  },
  {
    "data": {
      "id": "demo::StorageService",
      "label": "StorageService",
      "type": "Interface",
      "parent": "demo"
    }
  },
  {
    "data": {
      "id": "e0",
      "source": "demo::Engine",
      "target": "demo::StorageService",
      "label": "UsesFieldType"
    }
  }
]
```
