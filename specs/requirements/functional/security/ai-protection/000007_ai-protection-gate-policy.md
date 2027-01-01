---
id: "000007"
title: Protect Public Web Domains with CAP-gate and Dedicated Cap
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-01
structures:
  - "000001"
  - "000002"
implementation:
  - services/cap.nix
  - services/stalwart.nix
  - services/pocket-id.nix
scope:
  - .
---

# Protect Public Web Domains with CAP-gate and Dedicated Cap

`srv01.ttke.eu` must run `srv.cap` on `127.0.0.1:11118` and `srv.capGate` on `127.0.0.1:11115`.
`srv01.ttke.eu` must set `srv.cap.analytics.backend` to `duckdb`, `retentionDays` to `30`, and `logChallenges` to `false`.
`srv01.ttke.eu` must enable `srv.capGate.events` to report gate decisions to Cap.
Caddy must apply `(gate)` to `mcds.moe`, `hilfe.thohme.de`, and `pics.mcds.moe`.
Caddy must omit `(gate)` on `cap.mcds.moe`, `api.mcds.moe`, `mail.mcds.moe`, and `id.mcds.moe`.

Reason: Browser-facing sites need proof-of-work protection with privacy-preserving analytics while API, captcha, and mail endpoints stay directly reachable.

Test: Evaluate `srv01` and check Cap analytics settings, `CAP_GATE_EVENTS`, and Caddy `(gate)` usage on each host.
