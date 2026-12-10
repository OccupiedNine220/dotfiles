{ config, pkgs, ... }:

{

  programs.hyprlock = {

    enable = true;

    settings = {

      general = {

        disable_loading_bar = true;

        hide_cursor = false;

        grace = 0;

        no_fade_in = false;

      };

      background = [

        {

          monitor = "";

          path = "/home/occupiednine220/power-lines-moon-anime-quite-night-4k-pb-1440x900.jpg";

        }

      ];

      label = [

        {

          monitor = "";

          text = ''cmd[update:1000] echo "$(date +'%H:%M')"'';

          color = "rgba(c0caf5ff)";

          font_size = 48;

          font_family = "Monocraft";

          position = "30, 80";

          halign = "left";

          valign = "bottom";

        }

        {

          monitor = "";

          text = ''cmd[update:60000] echo "$(date +'%A, %d %B')"'';

          color = "rgba(a9b1d6ff)";

          font_size = 18;

          font_family = "Monocraft";

          position = "30, 50";

          halign = "left";

          valign = "bottom";

        }

      ];

      input-field = [

        {

          monitor = "";

          size = "400, 60";

          outline_thickness = 3;

          dots_size = 0.25;

          dots_spacing = 0.3;

          dots_center = true;

          outer_color = "rgba(7aa2f7ee)";

          inner_color = "rgba(1a1b26dd)";

          font_color = "rgba(c0caf5ff)";

          fade_on_empty = true;

          fade_timeout = 2000;

          placeholder_text = ''<span foreground="##a9b1d6">Password</span>'';
          rounding = 0;
          hide_input = false;

          check_color = "rgba(9ece6aff)";

          fail_color = "rgba(f7768eff)";

          fail_text = ''<span foreground="##f7768e">Incorrect ($ATTEMPTS)</span>'';
          capslock_color = "rgba(f7768eff)";
          position = "0, -100";
          halign = "center";
          valign = "center";
        }
      ];
    };
  };
}
