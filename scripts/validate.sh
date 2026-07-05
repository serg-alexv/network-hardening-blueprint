#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

required_files=(
  "README.md"
  "AGENTS.md"
  "SECURITY.md"
  "CONTRIBUTING.md"
  "LICENSE"
  "docs/blueshoes-alignment.md"
  "docs/public-guide.md"
  "config/openwrt/easy/README.md"
  "config/openwrt/easy/network.example"
  "config/openwrt/easy/wireless.example"
  "config/openwrt/easy/firewall.example"
  "config/openwrt/easy/dhcp.example"
  "config/openwrt/gateway/README.md"
  "config/openwrt/gateway/network.example"
  "config/openwrt/gateway/wireless.example"
  "config/openwrt/gateway/firewall.example"
  "config/openwrt/gateway/dhcp.example"
  "config/openwrt/ap/README.md"
  "config/openwrt/ap/network.example"
  "config/openwrt/ap/wireless.example"
  "config/openwrt/ap/firewall.example"
  "config/openwrt/ap/dhcp.example"
  "config/openwrt/enterprise/README.md"
  "config/openwrt/enterprise/network.example"
  "config/openwrt/enterprise/wireless.example"
  "config/openwrt/enterprise/firewall.example"
  "config/openwrt/enterprise/dhcp.example"
  "config/macos/README.md"
  "config/macos/profile.example.md"
)

missing=0
for rel_path in "${required_files[@]}"; do
  if [[ ! -f "$repo_root/$rel_path" ]]; then
    printf 'missing: %s\n' "$rel_path" >&2
    missing=1
  fi
done

if [[ "$missing" -ne 0 ]]; then
  exit 1
fi

printf 'validation passed\n'
