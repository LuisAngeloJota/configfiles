{ config, pkgs, ... }:
{
  systemd.services.tailscaled.environment.TS_DEBUG_FIREWALL_MODE = "nftables";
  services.tailscale.enable = true;
}
