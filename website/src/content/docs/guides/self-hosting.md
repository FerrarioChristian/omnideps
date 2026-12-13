---
title: Docker & Self-Hosting
description: Deploy the Omnideps engine, documentation site, and online playground on your own server behind Nginx.
order: 2
---

# Docker & Self-Hosting

Omnideps ships with production Dockerfiles, a multi-container `docker-compose.yml`, and an Nginx reverse proxy template (`nginx.conf.example`) so you can self-host both the documentation site and the live `/demo` code playground on a single server.

---

## Architecture Overview

```text
Browser (HTTPS :443)
        │
        ▼
  Nginx Reverse Proxy  (SSL, 64 KB body cap, 15 req/min rate limit)
        │
        ▼  http://127.0.0.1:5003
  omnideps-website     (SvelteKit SSR + /demo + /api/analyze security proxy)
        │
        ▼  http://omnideps-api:3000  (internal Docker network)
  omnideps-api         (unmodified Rust binary running `omnideps serve`)
```

Both containers bind exclusively to `127.0.0.1` on the host (`5003` for the website and `5004` for the API) and run with strict resource caps (`1.0` CPU, `512M` RAM).

---

## 1. Build & Launch with Docker Compose

From the root of the Omnideps repository:

```bash
git clone https://github.com/FerrarioChristian/omnideps.git
cd omnideps
docker compose up -d --build
```

Verify both containers are running:

```bash
docker compose ps
```

* Website & Playground UI: `http://127.0.0.1:5003`
* Omnideps Engine API (internal/loopback): `http://127.0.0.1:5004`

---

## 2. Configure Nginx Reverse Proxy

Use `nginx.conf.example` in the repository root as your starting point:

```text title="nginx.conf.example"
limit_req_zone $binary_remote_addr zone=omnideps_limit:10m rate=15r/m;

server {
    listen 80;
    server_name omnideps.example.com;

    # Limit source snippet payload size to 64 KB
    client_max_body_size 64k;
    proxy_read_timeout 30s;

    location /api/analyze {
        limit_req zone=omnideps_limit burst=5 nodelay;
        limit_req_status 429;

        proxy_pass http://127.0.0.1:5003;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    location / {
        proxy_pass http://127.0.0.1:5003;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
    }
}
```

Enable HTTPS on port `443` with Certbot / Let's Encrypt or your existing TLS termination layer.

---

## 3. Built-In Security Guardrails

When serving the public `/demo` playground, requests pass through the SvelteKit server proxy (`POST /api/analyze`) before reaching `omnideps-api`:

* **In-Memory Snippet Only:** Forwards strictly `{ code, extension }` — filesystem paths are never accepted or forwarded.
* **Language Whitelist:** Allows only `java`, `rs`, `py`, `c`, and `cpp`.
* **Payload Limit:** Rejects payloads over **64 KB** (`HTTP 413`).
* **Rate Limiting:** Enforces **20 requests/minute per IP** at the application layer (`HTTP 429`) alongside Nginx's `15r/m` network limit.
* **Execution Timeout:** Aborts stalled analyses after **10 seconds** (`HTTP 504`).
* **Non-Root Container:** The Rust engine container runs as non-root `omniuser` (UID `1001`).

---

## 4. Verify the Deployment

Send a test snippet to the proxied endpoint:

```bash
curl -X POST https://omnideps.example.com/api/analyze \
  -H "Content-Type: application/json" \
  -d '{"code":"interface Foo { void bar(); }","extension":"java"}'
```

A healthy deployment responds with `HTTP 200` and the Cytoscape elements JSON array.
