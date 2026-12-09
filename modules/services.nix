{ ... }:

{
  # Docker
  virtualisation.docker.enable = true;
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  services.openssh.enable = true;
  
  # Firewall
  networking.firewall = {
    enable = true;
    allowPing = true;
  };

  # Firmware updates
  services.fwupd.enable = true;

  # Power profiles
  services.power-profiles-daemon.enable = true;

  services.thermald.enable = true;

}
