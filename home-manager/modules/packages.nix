{ pkgs, ... }: {
  home.packages = with pkgs; [
    # User packages
    telegram-desktop abiword librewolf pinta pwvucontrol vesktop
    seahorse gnupg celluloid imv marktext taterclient-ddnet persepolis
    bruno
    # Archiver && File Manager
    pcmanfm xarchiver zip unrar-free
    # DEV packages
    go gopls delve golangci-lint golangci-lint-langserver
    postgresql docker gnumake
    rustc cargo rustfmt rust-analyzer rustlings clang lldb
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
