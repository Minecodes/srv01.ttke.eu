---
id: "000009"
title: Configure Stalwart Mail Server for srv01.ttke.eu
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-01
structures:
  - "000001"
implementation: null
scope:
  - .
---

# Configure Stalwart Mail Server for srv01.ttke.eu

`srv01.ttke.eu` must enable `srv.stalwart` with RocksDB storage and DKIM signing enabled.
Stalwart must set `server.hostname` to `srv01.ttke.eu` to match reverse DNS for `62.83.17.163` and `2a0a:4cc0:61:4965:94b5:c7ff:fec2:a22a`.
Stalwart must listen on `[::]:25`, `[::]:465`, `[::]:587`, `[::]:993`, and loopback `127.0.0.1:8080`.
Caddy must proxy `mail.ttke.eu` to `127.0.0.1:8080` for JMAP and webadmin access.
Stalwart must load admin and mail secrets from `sops-nix`.

Reason: Integrated RocksDB, JMAP, and webadmin replace legacy mail container stacks with lower memory overhead.

Test: Evaluate `services.stalwart` on `srv01` and verify `server.hostname`, RocksDB storage, `[::]` listeners, DKIM, and secret paths.
