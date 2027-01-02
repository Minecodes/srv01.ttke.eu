---
id: "000001"
title: Component Topology of srv01.ttke.eu
kind: structure
status: approved
owner: Minecodes
updated: 2027-01-02
diagram: component
implementation: null
scope:
  - .
---

# Component Topology of srv01.ttke.eu

`srv01.ttke.eu` must deploy the services, reverse-proxy routes, and WireGuard paths shown in the diagram.

## Diagram

```mermaid
flowchart TD
  Internet["Public Internet"]
  Caddy["Caddy (80/443)"]
  CapGate["CAP-gate (127.0.0.1:11115)"]
  CapService["Cap (127.0.0.1:11118)"]
  Valkey["Valkey (loopback)"]
  McdsService["mcds.moe Podman (127.0.0.1:11110)"]
  HilfeService["hilfe.thohme.de Podman (127.0.0.1:11117)"]
  ApiService["api.mcds.moe (127.0.0.1:3000)"]
  PicsService["pics.mcds.moe Podman (127.0.0.1:11114)"]
  Stalwart["Stalwart (25/465/587/993, 127.0.0.1:8080)"]
  PocketId["Pocket ID (127.0.0.1:1411)"]
  Ntfy["ntfy (127.0.0.1:2586)"]
  WireGuard["WireGuard wg0 (UDP 51820)"]
  ClientPeers["Client Peers (laptop, phone, pc)"]
  RemotePeers["Remote Peers (mc5, srv04, srv05 + VM subnet)"]

  Internet -->|HTTPS 443| Caddy
  Internet -->|SMTP/IMAPS| Stalwart
  Internet -->|UDP 51820| WireGuard

  Caddy -->|forward_auth /.cap/*| CapGate
  CapGate -->|verify PoW| CapService
  CapService -->|state| Valkey

  Caddy -->|gate mcds.moe| McdsService
  Caddy -->|gate hilfe.thohme.de| HilfeService
  Caddy -->|gdpr api.mcds.moe| ApiService
  Caddy -->|gate pics.mcds.moe| PicsService
  Caddy -->|cap.mcds.moe| CapService
  Caddy -->|mail.mcds.moe| Stalwart
  Caddy -->|id.mcds.moe| PocketId
  Caddy -->|ntfy.mcds.moe| Ntfy
  Caddy -->|reverse tunnel| WireGuard

  HilfeService -->|form captcha| CapService
  ApiService -->|verify captcha| CapService
  ApiService -->|SMTP| Stalwart

  WireGuard <-->|KDE Connect / split-tunnel| ClientPeers
  WireGuard <-->|reverse tunnel| RemotePeers
```

## Elements

| Element | Path | Meaning |
| --- | --- | --- |
| `Internet` | - | External clients, mail relays, AI scrapers, and WireGuard endpoints. |
| `Caddy` | - | Public reverse proxy terminating TLS on ports `80` and `443`. |
| `CapGate` | - | Local forward-auth gate protecting selected public web routes. |
| `CapService` | - | Dedicated Cap instance serving route and form proof-of-work challenges. |
| `Valkey` | - | Local in-memory store backing Cap challenge state. |
| `McdsService` | - | Podman OCI container serving `mcds.moe`. |
| `HilfeService` | - | Podman OCI container serving `hilfe.thohme.de`. |
| `ApiService` | - | Native Go systemd service serving `api.mcds.moe`. |
| `PicsService` | - | Podman OCI container serving `pics.mcds.moe`. |
| `Stalwart` | - | Mail server with RocksDB storage, JMAP, and webadmin. |
| `PocketId` | - | Native Pocket ID passkey OIDC identity provider. |
| `Ntfy` | - | Native declarative ntfy push notification server. |
| `WireGuard` | - | Hub interface `wg0` handling split-tunnel forwarding and reverse tunnels. |
| `ClientPeers` | - | Personal devices connected over `wg0` for split-tunnel KDE Connect traffic. |
| `RemotePeers` | - | Remote servers reachable over `wg0` for reverse-proxied services. |

Reason: One host topology diagram documents every public listener, loopback upstream, and tunnel path.

Test: Review the `srv01.ttke.eu` NixOS configuration against every element row in this diagram.
