# Enterprise OpenWrt profile

This profile is for a segmented office, nonprofit, or small-company network.

## Roles

- `mgmt` for router admin and network operations
- `work` for normal staff and work devices
- `guest` for visitors and short-lived access
- `iot` for printers, cameras, TVs, and other constrained devices
- `lab` for test systems and temporary experiments

## Core shape

- Primary WAN uses PPPoE
- Optional backup WAN can use DHCP on a second uplink
- IPv6 prefix delegation is enabled where the ISP supports it
- Management is kept separate from the work network
- Guest, IoT, and lab traffic stay isolated from each other by default
- Wireless is open only to the segments that need it

## Notes

- Replace every `REPLACE_ME` placeholder before deployment.
- Keep router admin access on the management network or an approved VPN.
- Leave the backup WAN disabled until a second uplink is ready.
- If you need policy routing, apply it only to approved device classes.
- Use the same `/etc/config/` copy-and-commit flow as the other profiles.

## Files

- `network.example`
- `wireless.example`
- `firewall.example`
- `dhcp.example`
