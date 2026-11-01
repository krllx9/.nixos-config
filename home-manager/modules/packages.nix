{ pkgs, ... }: {
  home.packages = with pkgs; [
    chromium
    thunar
    telegram-desktop
    cargo rustc rustfmt rust-analyzer go lldb lazygit
    papirus-icon-theme phinger-cursors
    seahorse gnupg
    wl-clipboard cliphist
    celluloid imv
    btop
    playerctl
        
    (wrapOBS {
      plugins = with pkgs.obs-studio-plugins; [
        wlrobs
      ];
    })
  ];
}
