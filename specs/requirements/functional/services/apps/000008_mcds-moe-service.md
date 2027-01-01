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
Caddy must proxy `mcds.moe` to `127.0.0.1:11110` behind `(gate)`.

Reason: Upstream CI publishes multi-arch OCI images for `mcds.moe` while CAP-gate blocks AI scrapers.

Test: Evaluate `srv.podman.containers` on `srv01` and confirm pinned image, `127.0.0.1:11110:80`, and `autoStart`.
