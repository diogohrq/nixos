{ config, pkgs, inputs, username, ... }:
{
  imports =
    [
      ./hardware-configuration.nix
      ../../modules/nixos/default.nix
    ];

  # Define the hostname
  networking.hostName = "nixos";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "bak";
    extraSpecialArgs = { inherit inputs username; };
    users = {
      ${username} = import ./home.nix;
    }; 
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.05";
}
