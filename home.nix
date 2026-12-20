{ pkgs, ... }:
{
  imports = [
    ./mango.nix
  ];

  home.username = "vibewill";
  home.homeDirectory = "/home/vibewill";
  home.stateVersion = "25.05";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    kitty
    git
    google-chrome
    luciole
    obs-studio
    fastfetch
    distrobox
    podman-compose
    cava 
  ];
}

