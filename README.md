# Blueshoes Deployment Blueprint

Safe, reproducible baseline for the public `Blueshoes` networking project and a macOS workstation.

## Author

Initial scaffold: `Codex <codex@openai.com>`.

## Upstream

- Public repo: [`serg-alexv/Blueshoes`](https://github.com/serg-alexv/Blueshoes)
- Public domain target: [`blueshoes.space`](https://blueshoes.space)
- Alignment note: [`docs/blueshoes-alignment.md`](docs/blueshoes-alignment.md)

## What this repo is for

- One primary router as the gateway
- One secondary router as a bridge or access point
- A macOS enterprise-hardening checklist
- Reproducible example configs with placeholders
- Validation helpers for sharing safely
- A phase-one OpenWrt baseline that keeps rollback and recovery first
- A public starting point for home users, remote workers, small offices, and lab setups

## What this repo is not for

- No VPN bypass
- No geo or regional circumvention
- No stealth or evasion
- No unauthorized access
- No secrets or tokens in git

## Who It Helps

| Use case | Start here | Why |
| --- | --- | --- |
| Home or family network | [`config/openwrt/easy/`](config/openwrt/easy/) | Small, reboot-persistent PPPoE + Wi-Fi setup |
| Two-router setup | [`config/openwrt/gateway/`](config/openwrt/gateway/) and [`config/openwrt/ap/`](config/openwrt/ap/) | Clean split between routing and access point duties |
| Managed Mac workstation | [`config/macos/`](config/macos/) | Apple-side hardening with simple manual steps |
| Open source contributor | [`docs/blueshoes-alignment.md`](docs/blueshoes-alignment.md) | Keeps changes aligned with the upstream safety model |
| General reader | [`docs/public-guide.md`](docs/public-guide.md) | Fast overview of the public-facing use cases |

## Topology

```mermaid
graph LR
    ISP[Internet / ISP] --> GW[Primary gateway router]
    GW --> AP[Secondary router in AP or bridge mode]
    AP --> Mac[macOS workstation]
    AP --> Trusted[Trusted devices]
    AP --> Guest[Guest devices]
    AP --> IoT[IoT devices]
    GW --> VPN[Work VPN or remote access]
```

## Repo layout

```text
config/
  openwrt/
    easy/
    gateway/
    ap/
  macos/
scripts/
```

## Recommended rollout

1. Start with `config/openwrt/easy/` for a single-router PPPoE + Wi-Fi setup.
2. Put the second router into AP or bridge mode after the baseline is stable.
3. Apply the OpenWrt example templates and replace placeholders.
4. Apply the macOS enterprise settings through MDM or a manual profile.
5. Run the validation script before sharing.

## Reproducibility notes

- Replace every `REPLACE_ME` value before deployment.
- Keep SSIDs, IP ranges, and VLAN IDs consistent across devices.
- Store secrets outside the repo.
- Use the same author metadata when you share or commit changes unless you intentionally rename it.
- OpenWrt configs survive reboot when they live under `/etc/config/`.
- If you edit configs with `uci`, run `uci commit` before rebooting.
- Blueshoes phase one is bounded: observe, snapshot, apply, validate, then roll back on failure.

## Quick start

```bash
cd config/openwrt/easy
cp *.example /etc/config/
```

Do the equivalent for the AP and macOS profile notes after you review the placeholders.

For a broader tour of the repo, read [`docs/public-guide.md`](docs/public-guide.md).
