{ pkgs, ... }:
{
  # Defines a user account
  users.users.diogo = {
    isNormalUser = true;
    description = "diogo";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };
}
