---
id: "000017"
title: Configure Pocket ID OIDC Service on srv01.ttke.eu
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-01
structures:
  - "000001"
implementation:
  - services/pocket-id.nix
scope:
  - .
---

# Configure Pocket ID OIDC Service on srv01.ttke.eu

`srv01.ttke.eu` must enable `srv.pocketId` on `127.0.0.1:1411` with `appUrl` set to `https://id.mcds.moe`.
`srv.pocketId` must enable `TRUST_PROXY` and disable telemetry with `ANALYTICS_DISABLED`.
`srv.pocketId` must load `ENCRYPTION_KEY` from `sops-nix` via systemd credentials.
Caddy must proxy `id.mcds.moe` to `127.0.0.1:1411`, omit `(gate)`, and send `X-Forwarded-For`.
Pocket ID must store users, passkeys, OIDC clients, and SMTP settings in SQLite under `/var/lib/pocket-id`.

Reason: Passkey-first OIDC centralizes login across self-hosted apps without adding heavy directory overhead to the VPS.

Test: Evaluate `services.pocket-id` and Caddy on `srv01` and check `APP_URL`, `HOST`, `PORT`, `ANALYTICS_DISABLED`, credentials, and Caddy route.
