---
id: "000015"
title: Update Public Flake Inputs via Scheduled GitHub Action
kind: workflow
status: approved
owner: Minecodes
updated: 2027-01-01
implementation:
  - .github/workflows/flake-update.yml
scope:
  - .github/workflows
---

# Update Public Flake Inputs via Scheduled GitHub Action

`.github/workflows/flake-update.yml` must run daily at `06:00` UTC and on `workflow_dispatch`.
The workflow must run `nix flake update nixpkgs sops-nix nix-servers comin`.
The workflow must not update the `secrets` flake input.
The workflow must open or update a pull request with `peter-evans/create-pull-request` when `flake.lock` changes.
The workflow must not push directly to `main`.

Reason: Selective updates keep public flake inputs current without private Codeberg SSH credentials in GitHub Actions.

Test: Check `.github/workflows/flake-update.yml` for `0 6 * * *`, selective `nix flake update`, and pull request creation.
