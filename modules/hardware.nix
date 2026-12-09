
{ pkgs, ... }:

{
  # Graphics
  hardware.graphics = {
    enable = true;

    extraPackages = with pkgs; [
      intel-media-driver
    ];
  };

  # Firmware
  hardware.enableRedistributableFirmware = true;

  # Intel CPU microcode
  hardware.cpu.intel.updateMicrocode = true;

  # Bluetooth
  hardware.bluetooth.enable = true;

  # SSD maintenance
  services.fstrim.enable = true;

  # Memory management
  zramSwap.enable = true;

  # Thunderbolt 4
  services.hardware.bolt.enable = true;
}

