{ config, lib, pkgs, ... }:

{
  
  environment.systemPackages = with pkgs; [
	temurin-bin
	jdt-language-server
	maven
  ];
}
