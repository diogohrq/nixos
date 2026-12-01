{ config, pkgs, username, ... }:
{
  home.username = username;
  home.homeDirectory = "/home/${username}";

  imports = [
    ../../modules/home-manager/default.nix 
  ];

  home.stateVersion = "26.05"; # Don't change

  home.enableNixpkgsReleaseCheck = false;

  home.packages = [
  ];

  home.file = {
  };

  home.sessionVariables = {
  };

  programs.home-manager.enable = true;
}
