{ pkgs, ... }: {
  home.packages = with pkgs; [
    # User packages
    telegram-desktop abiword librewolf gimp
    seahorse gnupg celluloid imv marktext taterclient-ddnet
    # Archiver && File Manager
    pcmanfm xarchiver zip unrar-free
    # DEV packages
    go gopls delve golangci-lint golangci-lint-langserver
    rustc cargo rustfmt rust-analyzer rustlings clang lldb
    nil nixd
    # Desktop environment    
    papirus-icon-theme phinger-cursors
    wl-clipboard cliphist swaybg playerctl gpu-screen-recorder
    # Shell utils
    btop vhs lazygit carapace yt-dlp
    ripgrep fd bat nushell starship
  ];
}   
