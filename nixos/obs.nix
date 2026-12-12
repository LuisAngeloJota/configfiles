{ config, pkgs, ... }:
{
  boot.extraModulePackages = with config.boot.kernelPackages; [
    v4l2loopback
  ];
  boot.kernelModules = [
    "v4l2loopback"
  ];
  boot.extraModprobeConfig = ''
    options v4l2loopback devices=1 video_nr=1 card_label=OBS exclusive_caps=1
  '';

  programs.obs-studio.enable = true;
  programs.obs-studio.package = ( pkgs.obs-studio.override { cudaSupport = true; } );
}
