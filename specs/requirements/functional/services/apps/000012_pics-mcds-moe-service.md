---
id: "000012"
title: Run pics.mcds.moe as Native NixOS Service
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

# Run pics.mcds.moe as Native NixOS Service

`srv01.ttke.eu` must enable `srv.apps.pics` using a package built from `https://codeberg.org/Minecodes/pics.mcds.moe`.
The service must bind to `127.0.0.1:11114` and load any runtime secrets from `sops-nix`.
Caddy must proxy `pics.mcds.moe` to `127.0.0.1:11114` behind `(gate)`.

Reason: Native deployment cuts memory use while CAP-gate protects hosted media from AI scrapers.

Test: Evaluate `srv.apps.pics` on `srv01` and verify port `11114`, `sops-nix` configuration, and Caddy `(gate)` routing.
