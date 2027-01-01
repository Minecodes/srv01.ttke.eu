---
id: "000010"
title: Run hilfe.thohme.de as Podman Container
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

# Run hilfe.thohme.de as Podman Container

`srv01.ttke.eu` must run `codeberg.org/minecodes/hilfe.thohme.de` pinned to a commit tag via `srv.podman`.
The container must map `127.0.0.1:11117` to container port `80` with `autoStart = true`.
Runtime secrets for the `cap.mcds.moe` form must come from `sops-nix`.
Caddy must proxy `hilfe.thohme.de` to `127.0.0.1:11117` behind `(gate)`.

Reason: Pinned Podman images avoid fragile frontend Nix builds and share the dedicated Cap instance.

Test: Evaluate `srv.podman.containers` on `srv01` and confirm pinned image, `127.0.0.1:11117:80`, `autoStart`, and `sops-nix` path.
