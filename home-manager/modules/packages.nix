{ pkgs, ... }: {
  home.packages = with pkgs; [
    chromium
    thunar
    telegram-desktop
    cargo rustc rustfmt rust-analyzer go lldb
    papirus-icon-theme
    phinger-cursors
    seahorse gnupg
    wl-clipboard cliphist
  ];
}
