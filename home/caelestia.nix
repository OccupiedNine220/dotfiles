{ ... }:

{
  programs.caelestia = {
    enable = true;
    systemd.enable = false;
    settings = {
      bar.statusIcons = [
        { id = "lockStatus"; enabled = true; }
        { id = "network"; enabled = true; }
        { id = "bluetooth"; enabled = false; }
        { id = "battery"; enabled = false; }
      ];
      paths.wallpaperDir = "~/Wallpapers";
    };
    cli = {
      enable = true;
      settings.theme.enableGtk = false;
    };
  };
}
