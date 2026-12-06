{ config, pkgs, ... }:
{
  networking.nftables.enable = true;

  users.users.la.extraGroups = [
    "incus-admin"
  ];

  virtualisation.incus.enable = true;
}
