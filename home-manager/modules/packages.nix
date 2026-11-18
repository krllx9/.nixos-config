{ pkgs, ... }: {
  home.packages = with pkgs; [
    # User packages
    telegram-desktop abiword librewolf pinta 
    seahorse gnupg celluloid imv marktext taterclient-ddnet
    # Archiver && File Manager
    pcmanfm xarchiver zip unrar-free
    # DEV packages
    go gopls delve golangci-lint golangci-lint-langserver
    rustc cargo rustfmt rust-analyzer rustlings clang lldb mold
    nil nixd
    # Desktop environment    
    papirus-icon-theme phinger-cursors
    wl-clipboard cliphist swaybg playerctl gpu-screen-recorder
    # Shell utils
    btop vhs lazygit carapace yt-dlp
    ripgrep fd bat nushell starship
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableNushellIntegration = true;
  };
}   
