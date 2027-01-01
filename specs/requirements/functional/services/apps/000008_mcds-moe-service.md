---
id: "000008"
title: Run mcds.moe as Podman Container
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-01
structures:
  - "000001"
implementation:
  - services/mcds.nix
scope:
  - .
---

# Run mcds.moe as Podman Container

`srv01.ttke.eu` must enable `srv.podman` and run `codeberg.org/minecodes/mcds.moe` pinned to a commit tag.
The container must map `127.0.0.1:11110` to container port `80` with `autoStart = true`.
Caddy must proxy `mcds.moe` to `127.0.0.1:11110` behind `(gate)` except legal and asset bypass routes.
Caddy on `mcds.moe` must proxy `/imprint`, `/imprint/*`, `/privacy`, `/privacy/*`, and `/_astro/*` via `(gdpr)`.

Reason: Upstream CI publishes multi-arch OCI images for `mcds.moe` while legal pages remain accessible without proof-of-work checks.

Test: Evaluate `srv.podman.containers` and Caddy on `srv01`, checking the pinned image, port mapping, `(gate)`, and `(gdpr)` bypass routes.
