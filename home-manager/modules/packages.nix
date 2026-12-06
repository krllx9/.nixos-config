{ pkgs, ... }: {
  home.packages = with pkgs; [
    # User packages
    telegram-desktop abiword ungoogled-chromium pinta pwvucontrol vesktop
    seahorse gnupg celluloid imv marktext taterclient-ddnet persepolis
    bruno netron
    # Archiver && File Manager
    pcmanfm xarchiver zip unrar-free
    # DEV packages
    go gopls delve golangci-lint golangci-lint-langserver gnumake
    rustc cargo rustfmt rust-analyzer rustlings clang lldb
    onnxruntime
    nil nixd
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
