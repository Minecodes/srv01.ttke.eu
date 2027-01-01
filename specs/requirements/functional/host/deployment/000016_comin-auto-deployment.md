---
id: "000016"
title: Deploy srv01.ttke.eu Automatically with Comin
kind: functional
status: approved
owner: Minecodes
updated: 2027-01-01
structures:
  - "000001"
implementation:
  - flake.nix
  - host/comin.nix
scope:
  - .
---

# Deploy srv01.ttke.eu Automatically with Comin

`srv01.ttke.eu` must import `github:nlewo/comin` and enable `srv.comin`.
`srv.comin` must poll `https://github.com/Minecodes/srv01.ttke.eu.git` branch `main` every `300` seconds and run `switch`.
`srv.comin` must use `/etc/ssh/ssh_host_ed25519_key` for `GIT_SSH_COMMAND` so `Minecodes/secrets` fetches automatically.
`srv.comin` must bind its exporter to `127.0.0.1` and leave GPG verification disabled for GitHub pull request merges.

Reason: Automated pull deployment applies reviewed `main` commits within five minutes while private secrets stay on the host.

Test: Check `services.comin` evaluation and `comin` systemd logs on `srv01.ttke.eu`.
