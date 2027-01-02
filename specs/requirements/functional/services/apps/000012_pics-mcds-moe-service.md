---
id: "000012"
title: Run pics.mcds.moe as Podman Container
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-02
structures:
  - "000001"
implementation:
  - services/pics.nix
scope:
  - .
---

# Run pics.mcds.moe as Podman Container

`srv01.ttke.eu` must run `ghcr.io/minecodes/pics.mcds.moe` pinned to a commit tag via `srv.podman`.
The container must map `127.0.0.1:11114` to container port `8080` with `autoStart = true`.
The container must serve static assets without runtime secret environment files.
The container must set `--read-only`, `--cap-drop=ALL`, `--security-opt=no-new-privileges:true`, and `--tmpfs=/tmp:rw,noexec,nosuid,size=16m`.
Caddy must proxy `pics.mcds.moe` to `127.0.0.1:11114` behind `(gate)`.

Reason: Pinned Podman images simplify static gallery deployment while container isolation and CAP-gate protect hosted media.

Test: Evaluate `srv.podman.containers` and Caddy on `srv01` and confirm the pinned image, `127.0.0.1:11114:8080`, `autoStart`, isolation flags, and `(gate)`.
