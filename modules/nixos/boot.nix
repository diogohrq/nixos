{ pkgs, ... }:
{
  # Bootloader
  boot.loader = { 
    systemd-boot = {
      enable = true;
      configurationLimit = 5;
    };
    efi.canTouchEfiVariables = true;
  };

  # Kernel version
  boot.kernelPackages = pkgs.linuxPackages_latest;
}
