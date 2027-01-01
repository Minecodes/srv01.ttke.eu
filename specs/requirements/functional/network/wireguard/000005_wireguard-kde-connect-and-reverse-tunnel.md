---
id: "000005"
title: Configure WireGuard Split-Tunnel for KDE Connect and Reverse Tunnel
kind: functional
status: approved
owner: Minecodes
updated: 2026-12-31
structures:
  - "000001"
implementation:
  - host/wireguard.nix
scope:
  - .
---

# Configure WireGuard Split-Tunnel for KDE Connect and Reverse Tunnel

`srv01.ttke.eu` must enable `srv.wireguard` on `wg0` using `10.100.0.1/24`, `fd31:bf08:57cb::1/128`, and UDP port `51820`.
`wg0` must load the server private key from `sops-nix` and register peers from `deployment`.
The peer list must include `mc5`, `laptop`, `phone`, `pc`, `jumppi`, `troja`, `srv04`, `srv05`, and `books`.
`wg0` must forward peer-to-peer traffic for split-tunnel KDE Connect ports `1714-1764` and reverse-tunnel upstreams.

Reason: Split-tunnel WireGuard links personal devices for KDE Connect and exposes remote services securely through Caddy.

Test: Evaluate `srv.wireguard` for `srv01` and confirm subnet addresses, port `51820`, and all nine peers.
