{ pkgs, username, ... }:
{
  # Defines a user account
  users.users.${username}  = {
    isNormalUser = true;
    description = username;
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };
}
