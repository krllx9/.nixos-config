{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    rubik
    font-awesome
    nerd-fonts.jetbrains-mono
  ];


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
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono NF SemiBold";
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

