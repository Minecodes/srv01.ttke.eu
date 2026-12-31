---
id: "000002"
title: CAP-gate Request Verification Sequence
kind: structure
status: approved
owner: Minecodes
updated: 2026-12-31
diagram: sequence
implementation: null
scope:
  - .
---

# CAP-gate Request Verification Sequence

Protected routes on `srv01.ttke.eu` must enforce the CAP-gate verification sequence shown in the diagram.

## Diagram

```mermaid
sequenceDiagram
  participant Browser
  participant Caddy
  participant CapGate
  participant CapService
  participant UpstreamService

  Browser ->> Caddy: GET /page
  Caddy ->> CapGate: forward_auth GET /.cap/check
  CapGate -->> Caddy: 401 Unauthorized
  Caddy -->> Browser: 307 Redirect /.cap/?redir=/page
  Browser ->> Caddy: GET /.cap/?redir=/page
  Caddy ->> CapGate: proxy /.cap/*
  CapGate ->> CapService: request PoW challenge
  CapService -->> CapGate: challenge payload
  CapGate -->> Browser: challenge page
  Browser ->> CapGate: submit solved PoW token
  CapGate ->> CapService: verify token
  CapService -->> CapGate: valid result
  CapGate -->> Browser: set cookie and redirect /page
  Browser ->> Caddy: GET /page with cookie
  Caddy ->> CapGate: forward_auth GET /.cap/check
  CapGate -->> Caddy: 200 OK
  Caddy ->> UpstreamService: proxy without tracking headers
  UpstreamService -->> Browser: HTTP response
```

## Elements

| Element | Path | Meaning |
| --- | --- | --- |
| `Browser` | - | Visitor client requesting a protected web route. |
| `Caddy` | - | Reverse proxy enforcing `(gate)` forward-auth checks. |
| `CapGate` | - | Verification gate serving `/.cap/*` and `/.cap/check`. |
| `CapService` | - | Dedicated Cap instance issuing and checking proof-of-work tokens. |
| `UpstreamService` | - | Protected backend (`mcds.moe`, `hilfe.thohme.de`, or `pics.mcds.moe`). |

Reason: A sequence diagram removes ambiguity between challenge redirects, cookie checks, and header stripping.

Test: Trace an unauthenticated `curl -i` request and a verified browser request against this sequence.
