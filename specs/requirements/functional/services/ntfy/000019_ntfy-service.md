---
id: "000019"
title: Configure Declarative ntfy Service on srv01.ttke.eu
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-02
structures:
  - "000001"
implementation:
  - services/ntfy.nix
scope:
  - .
---

# Configure Declarative ntfy Service on srv01.ttke.eu

`srv01.ttke.eu` must enable `srv.ntfy` on `127.0.0.1:2586` with `baseUrl` set to `https://ntfy.mcds.moe`.
`srv.ntfy` must set `behind-proxy`, `enable-login`, and `require-login` to `true`, `enable-signup` to `false`, and `auth-default-access` to `"deny-all"`.
`srv.ntfy` must set `upstream-base-url` to `https://ntfy.sh` and store auth, cache, attachments, and Web Push files under `/var/lib/ntfy-sh`.
`srv.ntfy` must load `NTFY_AUTH_USERS`, `NTFY_AUTH_TOKENS`, and VAPID Web Push settings from `config.sops.templates."ntfy.env".path`.
`srv.ntfy` must provision admin user `thies` plus users `scripts`, `uptime`, and `agents` through `ntfy.env`.
`srv.ntfy` must set `auth-access` rules `scripts:status:wo`, `uptime:uptime:wo`, `agents:*-agent:rw`, `*:backup:wo`, and `*:uptime:ro`.
Caddy must proxy `ntfy.mcds.moe` to `127.0.0.1:2586`, omit `(gate)`, and forward `X-Forwarded-For`.

Reason: Declarative ntfy configuration enforces per-role topic access, supports mobile and browser push, and keeps credentials out of Git.

Test: Evaluate `srv01` and check `services.ntfy-sh.settings`, `EnvironmentFile`, ACL rules, and the Caddy `ntfy.mcds.moe` virtual host.
