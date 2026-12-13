{ pkgs, ... }:

{
  programs.noctalia = {
    enable = true;

    systemd.enable = false;

    settings = {
      shell = {
        font_family = "JetBrainsMono Nerd Font";
        time_format = "{:%H:%M}";
        date_format = "%A, %x";
        clipboard_enabled = true;
      };

      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Tokyo-Night";
      };

      wallpaper = {
        enabled = true;
        fill_mode = "crop";
        directory = "~/Wallpapers";
        transition_on_startup = false;
      };

      bar.main = {
        position = "top";
        start = [
          "launcher"
          "wallpaper"
          "workspaces"
        ];
        center = [ "clock" ];
        end = [
          "media"
          "tray"
          "notifications"
          "clipboard"
          "network"
          "volume"
          "control-center"
          "session"
        ];
      };

      dock = {
        enabled = true;
        position = "bottom";
        auto_hide = true;
        reserve_space = false;
        show_running = true;
        magnification = true;
        pinned = [
          "kitty"
          "nemo"
          "helium"
          "fluxer"
          "steam"
        ];
      };

      idle = {
        pre_action_fade_seconds = 2.0;

        behavior = {
          dim = {
            timeout = 300;
            action = "command";
            enabled = true;
            command = "${pkgs.brightnessctl}/bin/brightnessctl -s set 10";
            resume_command = "${pkgs.brightnessctl}/bin/brightnessctl -r";
          };
          lock = {
            timeout = 600;
            action = "lock";
            enabled = true;
          };
          "screen-off" = {
            timeout = 900;
            action = "screen_off";
            enabled = true;
          };
        };
      };

      lockscreen = {
        enabled = true;
        lock_before_suspend = true;
        grace_period_seconds = 0;
        transition = [ "fade" ];
        transition_duration = 1500;
        tint_intensity = 0.3;
        wallpaper = "/home/occupiednine220/Wallpapers/anime-girl-and-kitten-walking-on-rails-in-joy-ez-1440x900-492070397.jpg";
      };
    };
  };
}
