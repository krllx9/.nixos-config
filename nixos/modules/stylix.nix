{ pkgs, ... }:
{
  stylix = {
    enable = true;
    autoEnable = true;

    targets = {
      plymouth.enable = false;
    };
    
    base16Scheme = "${pkgs.base16-schemes}/share/themes/nord.yaml";
    polarity = "dark";

    icons = {
      enable = true;
      package = pkgs.papirus-icon-theme;
      dark = "Papirus-Dark";
      light = "Papirus-Light";
    };

    cursor = {
      package = pkgs.phinger-cursors;
      name = "phinger-cursors-light";
      size = 20;
    };

    fonts = {
      monospace = {
        package = pkgs.jetbrains-mono;
        name = "JetBrains Mono Bold";
      };
      sansSerif = {
        package = pkgs.rubik;
        name = "Rubik Medium";
      };
      sizes = {
        terminal = 13;
        applications = 11;
      };
    };
  };
}

