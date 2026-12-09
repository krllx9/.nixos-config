{ pkgs, ... }: {
  home.packages = with pkgs; [
    # User packages
    telegram-desktop abiword ungoogled-chromium pinta pwvucontrol discord
    seahorse gnupg celluloid imv marktext ddnet persepolis
    bruno kdePackages.kdenlive
    # Archiver && File Manager
    pcmanfm xarchiver zip unrar-free
    # DEV packages
    go gopls delve golangci-lint golangci-lint-langserver gnumake
    rustc cargo rustfmt rust-analyzer rustlings
    clang lldb
    nil nixd
    zig
    # Desktop environment    
    papirus-icon-theme wl-clipboard cliphist playerctl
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
