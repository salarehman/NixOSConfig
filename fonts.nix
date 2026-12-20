{ pkgs, ... }:

{
  fonts = {
    packages = with pkgs; [
      cozette # cool for porgramming
      scientifica # another pixelfont used for waybar
      noto-fonts-color-emoji
      serenityos-emoji-font
      openmoji-color # Optional fallback for the ~100 Unicode emojis SerenityOS hasn't drawn yet
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = [ "CozetteVector" "SerenityOS Emoji" ];
        emoji = [ "SerenityOS Emoji" ];
      };
    };
  };
}
