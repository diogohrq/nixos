{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    pfetch
    fastfetch
    tree
  ];
}
