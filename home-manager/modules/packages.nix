{ pkgs, ... }: {
  home.packages = with pkgs; [
    # User packages
    telegram-desktop abiword ungoogled-chromium pinta pwvucontrol vesktop
    seahorse gnupg celluloid imv marktext bruno
    # Archiver && File Manager
    pcmanfm engrampa zip unrar-free unzip
    # DEV packages
    go gopls delve golangci-lint golangci-lint-langserver gnumake
    rustc cargo rustfmt rust-analyzer
    clang lldb
    nil nixd
    zig zls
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
  
  programs.zathura = {
    enable = true;
    options = {
      recolor = true;
      recolor-keephue = true;
      recolor-lightcolor = "#292e36";
      recolor-darkcolor = "#c5ccd6";
      default-bg = "#20252d";
      default-fg = "#c5ccd6";
    };
  };
}   
