{ ... }:
{
  programs.kitty = {
    enable = true;
    font = {
      name = "Cascadia Code NF";
      size = 13.5;
    };
    settings = {
      disable_ligatures = "never";
      background_opacity = "1";
      enable_audio_bell = false;
      hide_window_decorations = "yes";

      background = "#1e1e2e";
      foreground = "#c6d0f5";
      cursor = "#f2d5cf";
      selection_foreground = "#303446";
      selection_background = "#f2d5cf";
      color0 = "#414559";
      color8 = "#51576d";
      color1 = "#e78284";
      color9 = "#e78284";
      color2 = "#a6d189";
      color10 = "#a6d189";
      color3 = "#e5c890";
      color11 = "#e5c890";
      color4 = "#8ca0f3";
      color12 = "#8ca0f3";
      color5 = "#ca9ee6";
      color13 = "#ca9ee6";
      color6 = "#81c8be";
      color14 = "#81c8be";
      color7 = "#b5bfe2";
      color15 = "#a5adce";
    };
    extraConfig = ''
      symbol_map U+F000-U+F8FF Font Awesome 7 Free
      symbol_map U+F0000-U+FFFFF Font Awesome 7 Free
      symbol_map U+F120,U+F2DB Font Awesome 7 Free Solid
      symbol_map U+F17C Font Awesome 7 Brands
    '';
  };
}
