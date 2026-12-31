---
id: "000013"
title: Fit Active Services Within srv01 VPS Memory Budget
kind: non-functional
status: approved
owner: Minecodes
updated: 2026-12-31
structures:
  - "000001"
implementation: null
scope:
  - .
---

# Fit Active Services Within srv01 VPS Memory Budget

`srv01.ttke.eu` must run without a PostgreSQL daemon by using Stalwart RocksDB storage.
`srv01.ttke.eu` must deploy `mcds.moe`, `hilfe.thohme.de`, `api.mcds.moe`, and `pics.mcds.moe` as native systemd services without a Podman daemon.
`srv01.ttke.eu` must set a Valkey `maxmemory` cap so steady-state RAM fits within 2 GB with headroom.

Reason: The target `srv01.ttke.eu` VPS provides only 2 GB RAM and 2 vCores.

Test: After deployment, measure total active memory with `free -m` and verify available headroom stays above 300 MB.
