---
id: "000014"
title: Strip Client Headers and Disable Access Logs
kind: non-functional
status: approved
owner: Minecodes
updated: 2027-01-01
structures:
  - "000001"
implementation:
  - services/mcds.nix
  - services/api.nix
  - services/hilfe.nix
  - services/pics.nix
  - services/cap.nix
scope:
  - .
---

# Strip Client Headers and Disable Access Logs

Caddy on `srv01.ttke.eu` must apply `(gate)` or `(gdpr)` to `mcds.moe`, `hilfe.thohme.de`, `api.mcds.moe`, and `pics.mcds.moe`.
Those four upstreams must not receive `X-Forwarded-For`, `X-Real-IP`, `Forwarded`, `User-Agent`, `Referer`, `True-Client-IP`, or `Accept-Language`.
Caddy on `cap.mcds.moe` must strip `X-Forwarded-For`, `X-Real-IP`, `Forwarded`, `Referer`, `True-Client-IP`, and `Accept-Language`.
Caddy on `cap.mcds.moe` must forward `User-Agent` so Cap can reject non-browser clients.
Caddy virtual hosts on `srv01.ttke.eu` must not write HTTP access logs to disk.

Reason: Header removal and disabled access logs minimize personal data while Cap keeps `User-Agent` for bot checks.

Test: Check the generated Caddyfile for header removal directives, preserved `User-Agent` on `cap.mcds.moe`, and absent access log blocks.
