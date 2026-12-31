---
id: "000008"
title: Run mcds.moe as Native NixOS Service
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

# Run mcds.moe as Native NixOS Service

`srv01.ttke.eu` must enable `srv.apps.mcds` using a package built from `https://codeberg.org/Minecodes/mcds.moe`.
The service must bind to `127.0.0.1:11110` and load any runtime secrets from `sops-nix`.
Caddy must proxy `mcds.moe` to `127.0.0.1:11110` behind `(gate)`.

Reason: Native deployment avoids container overhead while CAP-gate protects the site from AI scrapers.

Test: Evaluate `srv.apps.mcds` on `srv01` and verify port `11110`, `sops-nix` configuration, and Caddy `(gate)` routing.
