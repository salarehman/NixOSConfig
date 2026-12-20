# configuration.nix
{ config, pkgs, ... }:

{
  imports = [
    ./gcc.nix
    ./rust.nix
    ./java.nix
  ];
}

