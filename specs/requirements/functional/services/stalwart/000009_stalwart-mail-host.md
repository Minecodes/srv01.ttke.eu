---
id: "000009"
title: Configure Stalwart Mail Server for srv01.ttke.eu
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-01
structures:
  - "000001"
implementation:
  - services/stalwart.nix
scope:
  - .
---

# Configure Stalwart Mail Server for srv01.ttke.eu

`srv01.ttke.eu` must enable `srv.stalwart` with RocksDB storage.
Stalwart must set `server.hostname` to `mail.mcds.moe` for reverse DNS `62.83.17.163` and `2a0a:4cc0:61:4965:94b5:c7ff:fec2:a22a`.
Stalwart must listen on `[::]:25`, `[::]:465`, `[::]:587`, `[::]:993`, and `127.0.0.1:8080`.
Caddy must proxy `mail.mcds.moe` to `127.0.0.1:8080` and send `X-Forwarded-For` for JMAP and webadmin access.
Caddy must proxy HTTP `/.well-known/acme-challenge/*` requests for `srv01.ttke.eu` and `mail.mcds.moe` to `127.0.0.1:8080`.
Stalwart must load the fallback admin secret from `sops-nix` via systemd credentials.
Stalwart webadmin must store domains, accounts, ACME settings, and DKIM keys in RocksDB.

Reason: Built-in RocksDB, ACME, and webadmin keep mail setup compact while Caddy serves HTTPS and sends client IPs.

Test: Evaluate `services.stalwart` and Caddy on `srv01` and check hostname, RocksDB storage, listeners, ACME proxy, and credentials.
