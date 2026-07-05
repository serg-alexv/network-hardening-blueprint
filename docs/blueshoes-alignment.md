# Blueshoes Alignment

This note keeps the local deployment blueprint aligned with the public `Blueshoes` repo.

## Upstream signals

- [`README.md`](https://github.com/serg-alexv/Blueshoes/blob/main/README.md) describes Blueshoes as a rollback-safe adaptive networking runtime.
- [`docs/rfcs/0012-phase1-scope.md`](https://github.com/serg-alexv/Blueshoes/blob/main/docs/rfcs/0012-phase1-scope.md) limits Phase 1 to OpenWrt-based validation, rollback safety, static fallback profiles, and basic telemetry.
- [`docs/rfcs/0002-rollback-model.md`](https://github.com/serg-alexv/Blueshoes/blob/main/docs/rfcs/0002-rollback-model.md) defines the transaction loop as snapshot, apply, validate, commit or rollback.
- [`docs/rfcs/0006-openwrt-state-snapshot.md`](https://github.com/serg-alexv/Blueshoes/blob/main/docs/rfcs/0006-openwrt-state-snapshot.md) says live kernel state should be snapshotted in memory, validated quickly, and only committed to UCI after success.
- [`docs/runtime-boundaries.md`](https://github.com/serg-alexv/Blueshoes/blob/main/docs/runtime-boundaries.md) separates runtime mutation from governance.
- [`packaging/openwrt/README.md`](https://github.com/serg-alexv/Blueshoes/blob/main/packaging/openwrt/README.md) confirms the OpenWrt packaging path for `bs-edge-agent`.

## Local repo mapping

- `config/openwrt/easy/` is the reboot-persistent starter profile.
- `config/openwrt/gateway/` is the multi-zone gateway template.
- `config/openwrt/ap/` is the bridge/AP template.
- `config/openwrt/enterprise/` is the segmented office or nonprofit template.
- `config/macos/` covers the Apple-side workstation hardening.

## Operating rule

Use the easy profile first. Keep changes small, validate connectivity, and only then expand into more complex profiles.
