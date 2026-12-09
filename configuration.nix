{ ... }:

{
  imports = [
    ./hardware-configuration.nix

    ./modules/boot.nix
    ./modules/nix-settings.nix
    ./modules/system.nix
    ./modules/users.nix
    ./modules/desktop.nix
    ./modules/hardware.nix
    ./modules/audio.nix
    ./modules/services.nix
    ./modules/fonts.nix
    ./modules/packages.nix
  ];

  system.stateVersion = "26.11";
}
