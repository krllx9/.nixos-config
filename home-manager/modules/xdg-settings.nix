{ config, ... }:
# Variables
let
  home = config.home.homeDirectory;

  browser = "chromium-browser.desktop";
  files   = "pcmanfm.desktop";
  archive = "engrampa.desktop";
  editor  = "dev.zed.Zed.desktop";
  images  = "imv.desktop";
  player  = "io.github.celluloid_player.Celluloid.desktop";
  office  = "abiword.desktop";
  md      = "marktext.desktop";
  pdf     = "org.pwmt.zathura.desktop";
in
{
  # User dirs
  xdg.userDirs = {
    enable = true;
    createDirectories = true;

    desktop     = home;
    templates   = home;
    publicShare = home;

    documents = "${home}/Documents";
    download  = "${home}/Downloads";
    music     = "${home}/Music";
    pictures  = "${home}/Pictures";
    videos    = "${home}/Videos";
  };

  # User shortcuts
  xdg.desktopEntries.warthunder = {
    name = "War Thunder";
    exec = "${home}/Games/WarThunder/launcher";
    icon = "${home}/Games/WarThunder/launcher.ico";
    categories = [ "Game" ];
    terminal = false;
  };
  
  xdg.desktopEntries.google-docs = {
    name = "Google Docs";
    exec = "chromium --app=https://docs.google.com/document/";
    icon = "text-x-generic";
    categories = [ "Office" ];
  };

  xdg.desktopEntries.youtube-music = {
    name = "YouTube Music";
    exec = "chromium --app=https://music.youtube.com";
    icon = "multimedia-audio-player";
    categories = [ "Audio" "Player" ];
  };
  
  # XDG Mime settings
  xdg = {
    enable = true;
    mime.enable = true;
    configFile."mimeapps.list".force = true;

    mimeApps = {
      enable = true;
      defaultApplications = {
        "text/html" = browser;
        "application/xhtml+xml" = browser;
        "x-scheme-handler/http" = browser;
        "x-scheme-handler/https" = browser;
        "application/pdf" = pdf;

        "inode/directory" = files;

        "application/zip" = archive;
        "application/gzip" = archive;
        "application/zstd" = archive;
        "application/x-tar" = archive;
        "application/x-compressed-tar" = archive;
        "application/x-bzip-compressed-tar" = archive;
        "application/x-xz-compressed-tar" = archive;
        "application/x-7z-compressed" = archive;
        "application/vnd.rar" = archive;
        "application/x-rar" = archive;

        "text/plain" = editor;
        "text/x-nix" = editor;
        "text/x-go" = editor;
        "text/rust" = editor;
        "text/x-csrc" = editor;
        "application/json" = editor;
        "application/toml" = editor;
        "text/markdown" = md;

        "image/png" = images;
        "image/jpeg" = images;
        "image/gif" = images;
        "image/webp" = images;
        "image/bmp" = images;

        "video/mp4" = player;
        "video/x-matroska" = player;
        "video/webm" = player;
        "audio/mpeg" = player;
        "audio/flac" = player;
        "audio/ogg" = player;

        "application/msword" = office;
        "application/rtf" = office;
        "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = office;
        "application/vnd.oasis.opendocument.text" = office;

        "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
        "x-scheme-handler/discord" = "vesktop.desktop";
      };
    };
  };
}
