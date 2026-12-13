{ pkgs, ... }:

{
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk pkgs.xdg-desktop-portal-wlr ];

    config = {
      common = {
        default = [ "gtk" "wlr" ];
        # GTK-портал не реализует ScreenCast/Screenshot, поэтому
        # скринкаст (Fluxer, Chromium, Electron) отдаём wlr-порталу.
        # Без этого приложение получает пустой список экранов:
        # "Screen sharing not supported".
        "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
        "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
      };
    };
  };
}
