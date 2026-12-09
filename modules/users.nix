{ ... }:

{
  users.users.rootless = {
    isNormalUser = true;
    description = "Rootless";
    createHome = true;
    home = "/home/rootless";

    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
      "libvirtd"
    ];
  };
}
