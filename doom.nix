{ pkgs, ... }:

let
  # Override the EXWM package to use a version still available upstream
  exwmFixed = pkgs.emacsPackages.exwm.overrideAttrs (old: {
    version = "0.34.0.20250619.190703"; # Use a newer version number
    src = pkgs.fetchurl {
      url = "https://elpa.gnu.org/devel/exwm-0.34.0.20250619.190703.tar";
      # You need to fill in the correct hash for this tarball
      # After the first build attempt, Nix will report the expected hash; replace this value with it
      hash = "";
    };
  });
in
{
  # Then, use exwmFixed in your configuration
  # For example, if you are using the NixOS module:
  services.xserver.windowManager.exwm = {
    enable = true;
    # If the module doesn't support passing a package directly, you can inject it via an overlay
  };
  
  # Or, more directly, use it in a custom session or an overlay
  nixpkgs.overlays = [
    (final: prev: {
      emacsPackages = prev.emacsPackages // {
        exwm = exwmFixed;
      };
    })
  ];
}
