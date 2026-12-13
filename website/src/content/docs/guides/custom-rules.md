---
title: Custom Rules & Tuning
description: How to customize Omnideps analysis and fine-tune resolution behavior.
order: 1
---

# Custom Rules & Tuning

Omnideps can be tuned for specialized architectures, unconventional monorepos, and custom symbol resolution using an `omnideps.json` configuration file.

---

## 1. Initializing Configuration

Always start by generating a complete baseline configuration file:

```bash
omnideps config init
```

This writes `omnideps.json` with the full `default_config` and per-language profiles (`java`, `rust`, `python`, `cpp`, `c`).

<div class="rounded-lg border bg-muted/30 p-4 text-sm my-4">
  <strong>Important:</strong> <code>omnideps.json</code> requires the complete schema (both <code>default_config</code> and all fields inside each configured language entry). Do <strong>not</strong> write a partial override file from scratch — run <code>omnideps config init</code> first and edit the specific fields you want to change.
</div>

---

## 2. Practical Configuration Recipes

### Example: Enabling Transitive Imports for Java Monorepos

Open the generated `omnideps.json`, locate `languages.java`, and flip `transitive_imports` to `true`:

```json
"java": {
  "modules": {
    "file_based": false,
    "directory_based": false,
    "package_decl_based": true,
    "namespace_based": false,
    "inline_mod_based": false
  },
  "transitive_imports": true,
  "self_keyword": "this",
  "self_type_keyword": null,
  "implicit_first_param_as_self": false,
  "extract_dynamic_fields": false,
  "assignment_type_aliases": false,
  "callable_types": false
}
```

### Example: Custom Receiver Keywords for a C++ Dialect

Locate `languages.cpp` inside your generated `omnideps.json` and change `self_keyword` (for example from `"this"` to `"self"`):

```json
"cpp": {
  "modules": {
    "file_based": false,
    "directory_based": false,
    "package_decl_based": false,
    "namespace_based": true,
    "inline_mod_based": false
  },
  "transitive_imports": false,
  "self_keyword": "self",
  "self_type_keyword": null,
  "implicit_first_param_as_self": false,
  "extract_dynamic_fields": false,
  "assignment_type_aliases": false,
  "callable_types": true
}
```

---

## 3. Applying the Configuration

Pass the configuration file with the `--config` flag to any analysis, IR dump, or benchmark command:

```bash
# Analyze with custom rules
omnideps analyze ./my-repo --config ./omnideps.json -o ./output.json

# Dump IR with custom rules
omnideps dump-ir ./my-repo --config ./omnideps.json -o ./debug_ir.json

# Benchmark with custom rules
omnideps benchmark run tests/benchmarks/benchmark-java --config ./omnideps.json
```
