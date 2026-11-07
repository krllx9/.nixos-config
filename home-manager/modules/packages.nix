{ pkgs, ... }: {
  home.packages = with pkgs; [
    # User packages
    ungoogled-chromium telegram-desktop abiword gnumeric
    seahorse gnupg celluloid imv
    marktext legcord
    # Archiver && File Manager
    thunar thunar-archive-plugin xarchiver zip unrar-free
    # DEV packages
    rustc cargo rustfmt rust-analyzer clang lldb
    go gopls delve golangci-lint golangci-lint-langserver
    nil nixd
    # Desktop environment    
    papirus-icon-theme phinger-cursors
    wl-clipboard cliphist swaybg playerctl gpu-screen-recorder
    # Shell utils
    btop vhs lazygit carapace
    ripgrep fd bat nushell starship
  ];
}
