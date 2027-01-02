---
id: "000018"
title: Configure Multi-Domain Tinyauth Forward-Auth on srv01.ttke.eu
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-02
structures:
  - "000001"
implementation:
  - services/tinyauth.nix
  - services/tunnels.nix
scope:
  - .
---

# Configure Multi-Domain Tinyauth Forward-Auth on srv01.ttke.eu

`srv01.ttke.eu` must run four `srv.tinyauth.instances` bound to `127.0.0.1` on ports `3010` through `3013`.
`srv01.ttke.eu` must expose `auth.mcds.moe` on `3010`, `auth.ttke.eu` on `3011`, `auth.thohme.de` on `3012`, and `auth.minecodes.de` on `3013`.
Each instance must authenticate through Pocket ID at `https://id.mcds.moe` with `groups` scope and `autoRedirect` set to `"pocketid"`.
Each instance must load the Pocket ID client secret from `config.sops.templates."tinyauth.env".path`.
Caddy must route `status.ttke.eu` to `management` (`10.101.0.3`) port `3002` in `tinyauth` mode for groups `uptime`, `management`, and `admins`.
Caddy must route `home.mcds.moe` to `management` (`10.101.0.3`) port `11111` in `tinyauth` mode for groups `family` and `admins`.
Caddy must route `homebox.ttke.eu` to `management` (`10.101.0.3`) port `7745` in `tinyauth` mode for any authenticated Pocket ID user.
Caddy must route `pve.ttke.eu` to peer `srv05` port `8006` over HTTPS with `insecureTls` in `tinyauth` mode for group `admins`.

Reason: Separate loopback Tinyauth instances isolate cookies per root domain and enforce Pocket ID group access on reverse tunnels.

Test: Evaluate `srv01`, run `caddy validate`, and verify all four Tinyauth units and group ACLs.
