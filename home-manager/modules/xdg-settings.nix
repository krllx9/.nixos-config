{ ... }:
{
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

  
  xdg = {
    enable = true;
    mime.enable = true;
    configFile."mimeapps.list".force = true;

    mimeApps = {
      enable = true;
      defaultApplications = {
        "application/zip" = [ "xarchiver.desktop" ];
        "application/x-tar" = [ "xarchiver.desktop" ];
        "application/x-compressed-tar" = [ "xarchiver.desktop" ];
        "application/x-bzip-compressed-tar" = [ "xarchiver.desktop" ];
        "application/x-xz-compressed-tar" = [ "xarchiver.desktop" ];
        "application/x-7z-compressed" = [ "xarchiver.desktop" ];
        "application/vnd.rar" = [ "xarchiver.desktop" ];
        "application/x-rar" = [ "xarchiver.desktop" ];
      };
      associations.removed = {
        "application/zip" = [ "org.pwmt.zathura.desktop" "org.pwmt.zathura-cb.desktop" ];
        "application/x-7z-compressed" = [ "org.pwmt.zathura.desktop" "org.pwmt.zathura-cb.desktop" ];
        "application/vnd.rar" = [ "org.pwmt.zathura.desktop" "org.pwmt.zathura-cb.desktop" ];
      };
    };
  };
}
