---
id: "000012"
title: Run pics.mcds.moe as Podman Container
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-01
structures:
  - "000001"
implementation: null
scope:
  - .
---

# Run pics.mcds.moe as Podman Container

`srv01.ttke.eu` must run `codeberg.org/minecodes/pics.mcds.moe` pinned to a commit tag via `srv.podman`.
The container must bind strictly to `127.0.0.1:11114` with `autoStart = true`.
Runtime secrets must come from `sops-nix`.
Caddy must proxy `pics.mcds.moe` to `127.0.0.1:11114` behind `(gate)`.

Reason: Pinned Podman images simplify frontend deployment while CAP-gate protects hosted media from AI scrapers.

Test: Evaluate `srv.podman.containers` on `srv01` and confirm pinned image, `127.0.0.1:11114`, `autoStart`, and Caddy `(gate)` routing.
