# Public Guide

Blueshoes is a public, safety-first networking blueprint. It is useful when you want a network setup that is easy to understand, easy to share, and hard to break.

## Best starting points

### 1. Simple internet at home

- Use [`config/openwrt/easy/`](../config/openwrt/easy/).
- Keep one router as the gateway.
- Keep Wi-Fi on the same box or on a bridge/AP that stays out of the way.
- Use this when you just want the network to keep working after reboot.

### 2. Two-router cleanup

- Use [`config/openwrt/gateway/`](../config/openwrt/gateway/) and [`config/openwrt/ap/`](../config/openwrt/ap/).
- Put routing and DHCP on one device only.
- Put the second device in AP or bridge mode.
- Use this when your current setup has grown messy and needs separation.

### 3. Mac workstation hardening

- Use [`config/macos/`](../config/macos/).
- Turn on disk encryption, firewall, 802.1X, and strong account sign-in.
- Use this when the Mac is your main work device.

### 4. Enterprise office or nonprofit

- Use [`config/openwrt/enterprise/`](../config/openwrt/enterprise/).
- Keep management, work, guest, IoT, and lab traffic on separate zones.
- Use PPPoE as the primary WAN and a DHCP backup uplink if you have one.
- Use this when you need a network that can support staff, visitors, and lab work without mixing them together.

### 5. Public project alignment

- Read [`docs/blueshoes-alignment.md`](./blueshoes-alignment.md).
- Keep changes inside the snapshot, apply, validate, rollback model.
- Use this when you want to contribute safely or understand the doctrine.

## Why this repo exists

- Make network setups more predictable.
- Keep recovery simple.
- Give people a public example they can copy and adapt.
- Avoid fragile, hidden, or magic behavior.

## What to do next

1. Pick the smallest matching folder.
2. Replace the `REPLACE_ME` placeholders.
3. Validate before you commit.
4. Share the repo only after the config is understandable to someone new.

## Safety line

- No bypass workflows.
- No stealth or evasion.
- No secrets in git.
- No instructions that depend on hidden state.
