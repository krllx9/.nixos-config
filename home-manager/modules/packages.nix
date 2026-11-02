{ pkgs, ... }: {
  home.packages = with pkgs; [
    chromium thunar telegram-desktop libreoffice
    cargo rustc rustfmt rust-analyzer lldb lazygit
    go gopls delve golangci-lint-langserver
    nil nixd
    papirus-icon-theme phinger-cursors
    seahorse gnupg celluloid imv
    wl-clipboard cliphist swaybg playerctl
    btop vhs lazygit superfile
    ripgrep fd bat nushell starship
  ];
}
