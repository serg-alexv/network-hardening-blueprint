# Gateway template

This folder holds the primary router templates.

## Intended role

- Only gateway and NAT device
- Only DHCP server on the network
- Owns the trusted LAN IP range

## Placeholder values

- `192.168.10.1` = trusted LAN gateway
- `192.168.20.1` = management network
- `192.168.30.1` = guest network
- `192.168.40.1` = IoT network

## Notes

- Replace the physical port names with your own router layout.
- Keep the AP in bridge mode and point its uplink at this gateway.
- Copy the `.example` files into `/etc/config/` only after you have reviewed the values.

