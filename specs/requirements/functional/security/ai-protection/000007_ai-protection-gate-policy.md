---
id: "000007"
title: Protect Public Web Domains with CAP-gate and Dedicated Cap
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-02
structures:
  - "000001"
  - "000002"
implementation:
  - services/cap.nix
  - services/mcds.nix
  - services/api.nix
  - services/hilfe.nix
  - services/pics.nix
  - services/stalwart.nix
  - services/pocket-id.nix
  - services/ntfy.nix
scope:
  - .
---

# Protect Public Web Domains with CAP-gate and Dedicated Cap

`srv01.ttke.eu` must run `srv.cap` on `127.0.0.1:11118` and `srv.capGate` on `127.0.0.1:11115`.
`srv01.ttke.eu` must set `srv.cap.analytics.backend` to `duckdb`, `retentionDays` to `30`, and `logChallenges` to `false`.
`srv01.ttke.eu` must enable `srv.capGate.events` to report gate decisions to Cap.
`srv01.ttke.eu` must configure `srv.capGate.policy` to allow `/imprint`, `/privacy`, and `/_astro/*` on `mcds.moe` before default rules.
Caddy must apply `(gate)` to `mcds.moe`, `hilfe.thohme.de`, and `pics.mcds.moe`.
Caddy on `mcds.moe` must bypass `(gate)` with `(gdpr)` for `/imprint`, `/imprint/*`, `/privacy`, `/privacy/*`, and `/_astro/*`.
Caddy must omit `(gate)` on `cap.mcds.moe`, `api.mcds.moe`, `mail.mcds.moe`, `id.mcds.moe`, and `ntfy.mcds.moe`.

Reason: Public sites need bot protection while legal pages stay freely accessible and API, captcha, and mail endpoints stay direct.

Test: Evaluate `srv01` and check Cap analytics, `CAP_GATE_EVENTS`, `CAP_POLICY`, and Caddy `(gate)` and `(gdpr)` routing.
