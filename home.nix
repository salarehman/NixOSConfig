{ config, lib, pkgs, inputs, ... }:

{
  imports = [ inputs.nix-doom-emacs-unstraightened.homeModule ];

  home.packages = with pkgs; [ ];
  programs.bash.enable = true;
  home.stateVersion = "26.05";

  programs.doom-emacs = {
    enable = true;
    doomDir = ./doom/doom.d;
  };

  programs.rofi = {
    enable = true;
    plugins = [ pkgs.rofi-calc ];
  };
}
