---
id: "000011"
title: Run api.mcds.moe as Native NixOS Service
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-01
structures:
  - "000001"
implementation:
  - flake.nix
  - services/api.nix
scope:
  - .
---

# Run api.mcds.moe as Native NixOS Service

`srv01.ttke.eu` must enable `srv.apps.api` built from `https://codeberg.org/Minecodes/api.mcds.moe` via `buildGoModule`.
The package must pin a deterministic `vendorHash` and bind strictly to `127.0.0.1:3000`.
The unit must load `CAP_URL`, `CAP_SECRET`, `LOG_FILE`, and Stalwart SMTP credentials from `sops-nix`.
Caddy must proxy `api.mcds.moe` to `127.0.0.1:3000` using `(gdpr)`.

Reason: Pure Go 1.25 builds reproducibly with `buildGoModule` and avoids an extra container layer.

Test: Evaluate `srv.apps.api` on `srv01` and verify `vendorHash`, port `127.0.0.1:3000`, secret keys, and Caddy `(gdpr)` routing.
