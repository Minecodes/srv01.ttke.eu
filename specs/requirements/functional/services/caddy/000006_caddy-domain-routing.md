---
id: "000006"
title: Route Public Domains and Reverse Tunnels Through Caddy
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-02
structures:
  - "000001"
implementation:
  - services/mcds.nix
  - services/api.nix
  - services/hilfe.nix
  - services/pics.nix
  - services/cap.nix
  - services/stalwart.nix
  - services/pocket-id.nix
  - services/tinyauth.nix
  - services/ntfy.nix
  - services/tunnels.nix
scope:
  - .
---

# Route Public Domains and Reverse Tunnels Through Caddy

Caddy on `srv01.ttke.eu` must terminate automatic HTTPS for every hosted domain and reverse tunnel.
Caddy must proxy `mcds.moe` to `127.0.0.1:11110`, `api.mcds.moe` to `127.0.0.1:3000`, and `pics.mcds.moe` to `127.0.0.1:11114`.
Caddy must proxy `hilfe.thohme.de` to `127.0.0.1:11117`, `cap.mcds.moe` to `127.0.0.1:11118`, and `mail.mcds.moe` to `127.0.0.1:8080`.
Caddy must proxy `id.mcds.moe` to `127.0.0.1:1411`.
Caddy must proxy `ntfy.mcds.moe` to `127.0.0.1:2586`.
Caddy must proxy `auth.mcds.moe`, `auth.ttke.eu`, `auth.thohme.de`, and `auth.minecodes.de` to `127.0.0.1` ports `3010` through `3013`.
Caddy must proxy HTTP `/.well-known/acme-challenge/*` requests for `srv01.ttke.eu` and `mail.mcds.moe` to `127.0.0.1:8080`.
Caddy must route configured reverse-tunnel virtual hosts over `10.100.0.0/24` and `10.101.0.0/24`.
Caddy must route `books.ttke.eu` to `10.101.0.2:5000` in `gdpr` mode.

Reason: One Caddy ingress centralizes TLS certificates, loopback routing, Stalwart ACME routes, and WireGuard reverse-tunnel exposure.

Test: Run `caddy validate` on the `srv01` Caddyfile and check every domain, ACME route, and upstream mapping.
