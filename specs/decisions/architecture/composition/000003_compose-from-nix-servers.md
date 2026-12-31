---
id: "000003"
title: Compose srv01.ttke.eu From nix-servers and Secrets Flakes
kind: decision
status: approved
owner: Minecodes
updated: 2026-12-31
implementation: null
scope:
  - .
---

# Compose srv01.ttke.eu From nix-servers and Secrets Flakes

`srv01.ttke.eu` must compose its host configuration from `nix-servers`, `sops-nix`, `Minecodes/secrets`, and pinned Codeberg app inputs.

## Context

`srv01.ttke.eu` migrates from legacy Docker Compose files to a declarative NixOS flake.
Shared server modules live in `nix-servers`, while encrypted secrets already live in `Minecodes/secrets`.

## Decision

The `srv01.ttke.eu` flake must import `nix-servers`, `sops-nix`, and `git+ssh://git@codeberg.org/Minecodes/secrets.git`.
The flake must pin Codeberg inputs for `mcds.moe`, `hilfe.thohme.de`, `api.mcds.moe`, and `pics.mcds.moe`.

## Alternatives

| Alternative | Cause to not choose it |
| --- | --- |
| Inline all NixOS modules inside `srv01.ttke.eu`. | Inlining duplicates reusable modules needed by other servers. |
| Keep legacy Docker Compose stacks on `srv01.ttke.eu`. | Compose lacks declarative OS state, native systemd sandboxing, and atomic rollbacks. |

## Consequences

The `srv01.ttke.eu` repository stays small and focuses strictly on host-specific values.
Updates to shared modules or app repos flow cleanly through `flake.lock`.

Reason: Composing external flakes reuses existing modules and secrets while keeping deployments reproducible.

Test: Inspect `flake.nix` and confirm all required inputs and `nixosConfigurations.srv01` outputs exist.
