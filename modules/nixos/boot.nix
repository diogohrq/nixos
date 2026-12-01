{ pkgs, ... }:
{
  # Bootloader
  boot.loader = { 
    timeout = 3;
    systemd-boot = {
      enable = true;
      configurationLimit = 5;
    };
    efi.canTouchEfiVariables = true;
  };

  # Kernel version
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # SSD Trim
  services.fstrim.enable = true;
}
