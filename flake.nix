{
  description = "my first flake";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-doom-emacs-unstraightened = {
      url = "github:marienz/nix-doom-emacs-unstraightened";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # For EXWM
    emacs-overlay.url = "github:nix-community/emacs-overlay";



  sddm-tui.url = "github:qboileau/sddm-tui";
  sddm-tui.inputs.nixpkgs.follows = "nixpkgs";
  };


  
  outputs = { self, nixpkgs, home-manager, emacs-overlay, sddm-tui,  ... } @ inputs:
  let
    lib = nixpkgs.lib;
  in {
    nixosConfigurations = {
      laptop = lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./configuration.nix
          ./fonts.nix
	  ./compiler.nix
          home-manager.nixosModules.home-manager
           {
             home-manager.useGlobalPkgs = true;
             home-manager.useUserPackages = true;
             home-manager.extraSpecialArgs = { inherit inputs; };
             home-manager.users = {
               sabotabby = import ./home.nix;
            };
           } 

          inputs.sddm-tui.nixosModules.default

          { nixpkgs.overlays = [ emacs-overlay.overlays.default ]; }
        ];
      };
    };
  };
}
