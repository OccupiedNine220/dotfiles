{ config, pkgs, ... }:

{
  services.hyprpaper = {
    enable = true;
    settings = {
      preload = [
        "${config.home.homeDirectory}/power-lines-moon-anime-quite-night-4k-pb-1440x900.jpg"
      ];
      wallpaper = [
        ",${config.home.homeDirectory}/power-lines-moon-anime-quite-night-4k-pb-1440x900.jpg"
      ];
      splash = false;
    };
  };
}
