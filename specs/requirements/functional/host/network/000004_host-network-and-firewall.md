---
id: "000004"
title: Configure Host Networking and Public Firewall Ports
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-01
structures:
  - "000001"
implementation:
  - host/network.nix
scope:
  - .
---

# Configure Host Networking and Public Firewall Ports

`srv01.ttke.eu` must set hostname `srv01` and domain `ttke.eu` so the FQDN matches reverse DNS `srv01.ttke.eu`.
`srv01.ttke.eu` must enable `systemd-resolved` with NetworkManager on interface `ens3`.
Interface `ens3` must use DHCPv4 for public IPv4 `62.83.17.163`.
Interface `ens3` must configure manual IPv6 `2a0a:4cc0:61:4965:94b5:c7ff:fec2:a22a/64` with gateway `fe80::1`.
The firewall must permit only TCP `22`, `25`, `80`, `443`, `465`, `587`, `993`, and UDP `51820` on IPv4 and IPv6.

Reason: Minimal firewall rules and static IPv6 preserve host reachability while exposing only required protocols.

Test: Evaluate `srv01` networking and firewall options and compare allowed ports against this list.
