---
id: "000014"
title: Strip Client Tracking Headers Before Upstream Proxying
kind: non-functional
status: approved
owner: Minecodes
updated: 2026-12-31
structures:
  - "000001"
implementation: null
scope:
  - .
---

# Strip Client Tracking Headers Before Upstream Proxying

Caddy on `srv01.ttke.eu` must apply `(gate)` or `(gdpr)` to `mcds.moe`, `hilfe.thohme.de`, `api.mcds.moe`, and `pics.mcds.moe`.
Upstream services must not receive `X-Forwarded-For`, `X-Real-IP`, `Forwarded`, `User-Agent`, `Referer`, or `True-Client-IP`.

Reason: Stripping client-identifying headers minimizes personal data exposure inside web applications.

Test: Inspect the generated Caddyfile and verify upstream header removal directives for all four virtual hosts.
