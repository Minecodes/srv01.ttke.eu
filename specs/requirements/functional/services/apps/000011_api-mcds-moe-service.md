---
id: "000011"
title: Run api.mcds.moe as Native NixOS Service
kind: functional
status: approved
owner: Minecodes
updated: 2026-12-31
structures:
  - "000001"
implementation: null
scope:
  - .
---

# Run api.mcds.moe as Native NixOS Service

`srv01.ttke.eu` must enable `srv.apps.api` using a package built from `https://codeberg.org/Minecodes/api.mcds.moe`.
The service must bind to `127.0.0.1:11113` and load `CAP_SECRET` and SMTP settings from `sops-nix`.
The SMTP settings must define `MAIL_HOST`, `MAIL_PORT`, `MAIL_USER`, `MAIL_PASS`, `MAIL_FROM`, and `MAIL_TO` for Stalwart.
Caddy must proxy `api.mcds.moe` to `127.0.0.1:11113` using `(gdpr)`.

Reason: The API verifies Cap form tokens and sends mail through Stalwart without browser gate redirects.

Test: Evaluate `srv.apps.api` on `srv01` and verify port `11113`, required environment keys, and Caddy `(gdpr)` routing.
