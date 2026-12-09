{ config, pkgs, ... }:

let
  sddm-wallpaper = pkgs.writeTextDir "share/sddm/themes/breeze/theme.conf.user" ''
    [General]
    background=${../assets/wall.png}
  '';
in
{
  services.desktopManager.plasma6.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    wayland.compositor = "kwin";
  };

  environment.plasma6.excludePackages = [
    pkgs.kdePackages.discover
  ];

  environment.systemPackages = [
    sddm-wallpaper
  ];
}
