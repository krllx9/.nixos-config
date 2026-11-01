{ pkgs, ... }:
let
  catppuccinMacchiatoBlue = pkgs.catppuccin-gtk.override {
    accents = [ "blue" ];
    size = "standard";
    tweaks = [ ];
    variant = "macchiato";
  };
in
{
  xdg.desktopEntries = {
    thunar-settings = {
      name = "Thunar Settings";
      exec = "thunar-settings";
      noDisplay = true;
    };
    thunar-bulk-rename = {
      name = "Bulk Rename";
      exec = "thunar --bulk-rename";
      noDisplay = true;
    };
  };
  
  xdg.userDirs = {
    enable = true;
    createDirectories = true; 
    
    documents = "$HOME/Documents";
    download = "$HOME/Downloads";
    music = "$HOME/Music";
    pictures = "$HOME/Pictures";
    videos = "$HOME/Videos";

    extraConfig = {
      XDG_DESKTOP_DIR = "$HOME";
      XDG_TEMPLATES_DIR = "$HOME";
      XDG_PUBLICSHARE_DIR = "$HOME";
    };
  };

  home.file.".themes/catppuccin-macchiato-blue-standard".source = "${catppuccinMacchiatoBlue}/share/themes/catppuccin-macchiato-blue-standard";
  home.file.".config/gtk-4.0/assets".source = "${catppuccinMacchiatoBlue}/share/themes/catppuccin-macchiato-blue-standard/gtk-4.0/assets";
  home.file.".config/gtk-4.0/gtk.css".source = "${catppuccinMacchiatoBlue}/share/themes/catppuccin-macchiato-blue-standard/gtk-4.0/gtk.css";

  gtk = {
    enable = true;
    
    theme = {
      name = "catppuccin-macchiato-blue-standard";
      package = catppuccinMacchiatoBlue;
    };

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };  

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = "catppuccin-macchiato-blue-standard";
    };
  };

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;     
    package = pkgs.phinger-cursors;
    name = "phinger-cursors-light";
    size = 20;                          
  };
}
