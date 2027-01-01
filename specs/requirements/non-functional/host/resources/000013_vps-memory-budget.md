---
id: "000013"
title: Fit Active Services Within srv01 VPS Memory Budget
kind: non-functional
status: approved
owner: Minecodes
updated: 2027-01-01
structures:
  - "000001"
implementation: null
scope:
  - .
---

# Fit Active Services Within srv01 VPS Memory Budget

`srv01.ttke.eu` must run without a PostgreSQL daemon by using Stalwart RocksDB storage.
`srv01.ttke.eu` must deploy `api.mcds.moe` natively and run `mcds.moe`, `hilfe.thohme.de`, and `pics.mcds.moe` via Podman.
`srv01.ttke.eu` must set a Valkey `maxmemory` cap so services fit within 4 GB RAM and 4 GB swap.

Reason: The host provides 3.8 GiB RAM, 4 GiB swap, and 2 vCores.

Test: After deployment, measure active memory with `free -m` and verify available RAM stays above 512 MB.
