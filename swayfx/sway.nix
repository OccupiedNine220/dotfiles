{ lib, ... }:

{
  wayland.windowManager.sway = {
    enable = true;
    package = null;
    checkConfig = false;
    systemd.enable = true;

    config = {
      modifier = "Mod4";
      terminal = "kitty";
      menu = "noctalia msg panel-toggle launcher";
      bars = [ ];
      defaultWorkspace = "workspace number 1";

      focus = {
        followMouse = false;
        mouseWarping = true;
      };

      floating = {
        titlebar = false;
        border = 2;
      };

      window = {
        border = 2;
        titlebar = false;
        hideEdgeBorders = "none";
      };

      gaps = {
        inner = 4;
        outer = 5;
        smartGaps = false;
        smartBorders = "off";
      };

      colors = {
        background = "#1a1b26";

        focused = {
          border = "#7aa2f7";
          background = "#1a1b26";
          text = "#c0caf5";
          indicator = "#7aa2f7";
          childBorder = "#7aa2f7";
        };

        focusedInactive = {
          border = "#565f89";
          background = "#1a1b26";
          text = "#a9b1d6";
          indicator = "#565f89";
          childBorder = "#565f89";
        };

        unfocused = {
          border = "#565f89";
          background = "#1a1b26";
          text = "#a9b1d6";
          indicator = "#565f89";
          childBorder = "#565f89";
        };

        urgent = {
          border = "#f7768e";
          background = "#1a1b26";
          text = "#f7768e";
          indicator = "#f7768e";
          childBorder = "#f7768e";
        };
      };

      output = {
        "*" = {
          bg = "#1a1b26 solid_color";
        };
        "HDMI-A-1" = {
          mode = "1440x900";
          position = "0 0";
          scale = "1";
          bg = "#1a1b26 solid_color";
        };
      };

      input = {
        "type:keyboard" = {
          xkb_layout = "us,ru";
          xkb_options = "grp:alt_shift_toggle";
        };
        "type:touchpad" = {
          tap = "enabled";
          natural_scroll = "enabled";
        };
      };

      keybindings = lib.mkOptionDefault {
        "Mod4+Return" = "exec kitty";
        "Mod4+q" = "exec kitty";
        "Mod4+e" = "exec nemo";
        "Mod4+space" = "exec noctalia msg panel-toggle launcher";
        "Mod4+s" = "exec noctalia msg panel-toggle control-center";
        "Mod4+comma" = "exec noctalia msg settings-toggle";
        "Mod4+Shift+v" = "exec noctalia msg panel-toggle clipboard";
        "Mod4+l" = "exec noctalia msg session lock";
        "Mod4+period" = "exec noctalia msg panel-toggle launcher \"/emo\"";

        "Mod4+c" = "kill";
        "Mod4+v" = "floating toggle";
        "Mod4+j" = "layout toggle split";

        "Print" = "exec noctalia msg screenshot-region";
        "Shift+Print" = "exec noctalia msg screenshot-fullscreen";

        "XF86AudioMute" = "exec noctalia msg volume-mute";
        "XF86AudioMicMute" = "exec noctalia msg mic-mute";
        "XF86AudioRaiseVolume" = "exec noctalia msg volume-up";
        "XF86AudioLowerVolume" = "exec noctalia msg volume-down";
        "XF86AudioPlay" = "exec noctalia msg media toggle";
        "XF86AudioPause" = "exec noctalia msg media toggle";
        "XF86AudioNext" = "exec noctalia msg media next";
        "XF86AudioPrev" = "exec noctalia msg media previous";
        "XF86AudioStop" = "exec noctalia msg media stop";
        "XF86Calculator" = "exec gnome-calculator";
        "XF86Mail" = "exec thunderbird";
      };
    };

    extraConfig = ''
      seat * xcursor_theme macOS 24

      corner_radius 13
      blur enable
      blur_radius 5
      blur_passes 2
      shadows enable
      shadow_blur_radius 20
      shadow_color #1a1b26cc
      default_dim_inactive 0.2
      dim_inactive_colors.unfocused #1a1b26cc

      exec noctalia
    '';
  };
}
