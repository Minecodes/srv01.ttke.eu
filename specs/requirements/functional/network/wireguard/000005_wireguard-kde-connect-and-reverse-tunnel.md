---
id: "000005"
title: Configure WireGuard Split-Tunnel for KDE Connect and Reverse Tunnel
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-01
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
The `srv05` peer must route the Proxmox VM subnet `10.101.0.0/24` and `fd31:bf08:57cb:1::/64` through `wg0`.
The `srv05` peer must list `10.100.0.9/32` first so `srv.caddy.routes` resolve `srv05` to the host address.

Reason: Split-tunnel WireGuard links personal devices for KDE Connect, exposes remote services through Caddy, and routes peers to Proxmox VMs.

Test: Evaluate `srv.wireguard` for `srv01` and confirm subnet addresses, port `51820`, all nine peers, and the `srv05` VM subnet routes.
