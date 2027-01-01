---
id: "000010"
title: Run hilfe.thohme.de as Podman Container
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-01
structures:
  - "000001"
implementation:
  - services/hilfe.nix
scope:
  - .
---

# Run hilfe.thohme.de as Podman Container

`srv01.ttke.eu` must run `codeberg.org/minecodes/hilfe.thohme.de` pinned to a commit tag via `srv.podman`.
The container must map `127.0.0.1:11117` to container port `80` with `autoStart = true`.
The container must serve static assets without runtime secret environment files.
Caddy must proxy `hilfe.thohme.de` to `127.0.0.1:11117` behind `(gate)`.

Reason: Pinned Podman images avoid fragile frontend Nix builds while `api.mcds.moe` verifies `cap.mcds.moe` form tokens.

Test: Evaluate `srv.podman.containers` and Caddy on `srv01`, checking the pinned image, `127.0.0.1:11117:80`, `autoStart`, and `(gate)`.
