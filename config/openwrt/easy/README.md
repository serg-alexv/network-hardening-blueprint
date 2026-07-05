# Blueshoes easy OpenWrt profile

This is the smallest usable profile:

- one router
- one Wi-Fi network
- one PPPoE WAN link
- reboot-persistent config under `/etc/config/`

## Use it first

1. Replace the `REPLACE_ME` values.
2. Copy the `.example` files into `/etc/config/`.
3. Commit the changes if you are editing through `uci`.
4. Reboot once and confirm the Wi-Fi and PPPoE settings survive.
5. Keep this as the phase-one baseline before adding any more advanced routing logic.

## Files

- `network.example`
- `wireless.example`
- `firewall.example`
- `dhcp.example`
