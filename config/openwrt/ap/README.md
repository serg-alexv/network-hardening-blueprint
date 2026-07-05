# Access point template

This folder holds the secondary router templates.

## Intended role

- Bridge or AP only
- No NAT
- No DHCP
- Management IP on the trusted LAN

## Placeholder values

- `192.168.10.2` = AP management address
- `REPLACE_ME-*` = SSIDs and keys

## Notes

- Keep wireless SSIDs mapped to the appropriate LAN, guest, and IoT segments.
- The gateway should remain the only router that hands out addresses.
- Copy the `.example` files into `/etc/config/` only after review.

