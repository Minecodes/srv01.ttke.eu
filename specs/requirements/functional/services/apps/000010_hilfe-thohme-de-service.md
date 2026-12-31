---
id: "000010"
title: Run hilfe.thohme.de as Native NixOS Service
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

# Run hilfe.thohme.de as Native NixOS Service

`srv01.ttke.eu` must enable `srv.apps.hilfe` using a package built from `https://codeberg.org/Minecodes/hilfe.thohme.de`.
The service must bind to `127.0.0.1:11117` and configure its form to use the dedicated `cap.mcds.moe` instance.
Runtime secrets must come from `sops-nix`.
Caddy must proxy `hilfe.thohme.de` behind `(gate)`.

Reason: Native deployment avoids container overhead and shares the dedicated Cap instance with CAP-gate.

Test: Evaluate `srv.apps.hilfe` on `srv01` and verify loopback port `11117`, Cap endpoint, and `sops-nix` file path.
