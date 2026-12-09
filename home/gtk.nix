{ pkgs, ... }:

{
  gtk = {
    enable = true;
    cursorTheme = {
      name = "macOS";
      package = pkgs.apple-cursor;
    };
    iconTheme = {
      name = "Papirus";
      package = pkgs.papirus-icon-theme;
    };
    theme = {
      name = "Tokyonight-Dark";
      package = pkgs."tokyonight-gtk-theme";
    };
  };
}
