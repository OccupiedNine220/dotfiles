{ pkgs, ... }:

{
  home.stateVersion = "26.11";

  home.pointerCursor = {
    enable = true;
    package = pkgs.apple-cursor;
    name = "macOS";
    size = 24;
    gtk.enable = false;
    x11.enable = true;
  };

  home.packages = [ pkgs.apple-cursor ];

  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    XCURSOR_THEME = "macOS";
    XCURSOR_SIZE = "24";
  };
}
