{ pkgs, ... }: {
  home.packages = with pkgs; [
    # User packages
    chromium thunar telegram-desktop abiword gnumeric
    seahorse gnupg celluloid imv
    # Programming languages packages
    cargo rustc rustfmt rust-analyzer lldb clang
    go gopls delve golangci-lint-langserver
    nil nixd
    # Desktop environment    
    papirus-icon-theme phinger-cursors
    wl-clipboard cliphist swaybg playerctl
    # Shell utils
    btop vhs lazygit carapace
    ripgrep fd bat nushell starship
  ];
}
