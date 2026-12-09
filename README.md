# NixOS Configuration

My personal NixOS configuration, managed declaratively using Nix flakes.

The configuration is organized into modular files to keep system settings clean, reusable, and easy to maintain.

## System

- **OS:** NixOS 26.11
- **Desktop Environment:** KDE Plasma 6
- **Display Manager:** SDDM
- **Bootloader:** systemd-boot
- **Shell:** Bash
- **Package Management:** Nix flakes

## Hardware

- **Laptop:** Dell Latitude 5420
- **CPU:** Intel Core i5-1145G7
- **GPU:** Intel Iris Xe Graphics
- **Wi-Fi:** Intel Wi-Fi 6 AX201
- **Storage:** NVMe SSD

## Repository Structure

```text
.
├── assets/
│   └── wall.png
├── modules/
│   ├── audio.nix
│   ├── boot.nix
│   ├── desktop.nix
│   ├── fonts.nix
│   ├── hardware.nix
│   ├── nix-settings.nix
│   ├── packages.nix
│   ├── services.nix
│   ├── system.nix
│   └── users.nix
├── configuration.nix
├── flake.nix
└── hardware-configuration.nix
```

## Features

- Modular NixOS configuration
- KDE Plasma 6 desktop environment
- Declarative package management
- Docker support
- PipeWire audio
- Bluetooth support
- ZRAM swap
- Automatic Nix garbage collection
- SSD TRIM
- Intel graphics acceleration
- Firmware update support

## Rebuilding

Build the configuration without applying changes:

```bash
sudo nixos-rebuild build --flake /etc/nixos#nixos
```

Apply the configuration:

```bash
sudo nixos-rebuild switch --flake /etc/nixos#nixos
```

Update flake inputs:

```bash
sudo nix flake update /etc/nixos
```

## Notes

This configuration is primarily designed for my Dell Latitude 5420.

The `hardware-configuration.nix` file contains machine-specific hardware and filesystem settings. It should be regenerated or reviewed when adapting this configuration for another machine.

**Status:** Work in progress.
