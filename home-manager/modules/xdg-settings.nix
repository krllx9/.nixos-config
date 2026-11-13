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
}
