---
title: omnideps serve
description: Launch the embedded web server and explore dependency graphs interactively.
order: 3
---

# `omnideps serve`

The `serve` command starts the embedded HTTP server and serves the interactive SvelteKit + Cytoscape.js visualizer bundled directly inside the Omnideps binary.

```bash
omnideps serve [OPTIONS]
```

---

## Behavior

* Initializes an embedded **Axum** HTTP server powered by **Tokio**.
* Serves the pre-compiled **SvelteKit + Cytoscape.js** web application directly from binary memory via `rust-embed` (zero external web assets required).
* **Loopback auto-open:** When bound to a loopback address (`--host 127.0.0.1` or `::1`), Omnideps automatically opens `http://localhost:<PORT>` in your default browser. When bound to `0.0.0.0` (the default, designed for headless servers and Docker containers), it skips browser auto-launch so it runs cleanly without a desktop environment.

---

## Options

| Flag | Long Flag | Env Var | Default | Description |
| :--- | :--- | :--- | :--- | :--- |
| | `--host <HOST>` | `HOST` | `0.0.0.0` | Network interface IP address to bind to. Use `127.0.0.1` for local-only access with automatic browser launch. |
| `-p` | `--port <PORT>` | | `3000` | TCP port to listen on. |
| `-h` | `--help` | | | Print help information. |

---

## Examples

### Local Desktop Launch (Auto-Opens Browser)

```bash
omnideps serve --host 127.0.0.1
```

Binds to `127.0.0.1:3000` and opens `http://localhost:3000` in your default browser.

### Headless / Container Launch

```bash
omnideps serve --port 3000
```

Binds to `0.0.0.0:3000` without attempting to open a GUI browser window.

### Custom Port

```bash
omnideps serve --host 127.0.0.1 --port 8080
```

---

## Embedded REST API

While running, `omnideps serve` exposes the HTTP endpoints used by the web visualizer and external integrations:

| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `POST` | `/api/analyze` | Analyzes a local path (`{ "path": "..." }`) or an in-memory source snippet (`{ "code": "...", "extension": "java" }`) and returns `{ "rawOutput": ..., "elements": [...] }`. |
| `GET` | `/api/benchmarks` | Lists built-in benchmark directories and generic test files embedded in the binary (`omnideps-builtin/...`). |
| `GET` | `/api/benchmark-suites` | Lists available language benchmark suites (e.g., `benchmark-java`, `benchmark-rust`). |
| `POST` | `/api/run-benchmark` | Runs an embedded benchmark suite (`{ "benchmark": "benchmark-java" }`) and returns its rendered Markdown report and JSON metrics. |
| `GET` | `/api/docs/tree` | Returns the navigation tree of embedded documentation files. |
| `GET` | `/api/docs/content?path=...` | Returns the raw Markdown content of a specific embedded documentation file. |

### Snippet Analysis Example

```bash
curl -X POST http://localhost:3000/api/analyze \
  -H "Content-Type: application/json" \
  -d '{"code":"interface Foo { void bar(); }","extension":"java"}'
```
