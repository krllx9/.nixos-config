{ ... }:

{
  programs.noctalia = {
    settings = {
      theme = {
        source = "wallpaper";
      };

      shell = {
        font_family = "Rubik Medium";

        animation = {
          speed = 1.1;
        };

        card_borders = false;
        external_ip_enabled = true;
      };

      theme.templates = {
        builtin_ids = [
          "gtk3"
          "gtk4"
          "helix"
          "foot"
          "niri"
          "qt"
          "btop"
        ];
      };

      bluetooth = {
        connect_when_enabled = true;
      };

      bar = {
        main = {
          layer = "overlay";
        };
        smart_auto_hide = true;
        auto_hide = false;
        auto_hide_reserve_space = false;
      };
    };
  };
}
