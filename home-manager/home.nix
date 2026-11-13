{ ... }: {
  stylix.targets = {
    qt.enable = false;
    zed.enable = false;
    starship.enable = false;
    waybar.enable = false;
    rofi.enable = false;
  };
    
  imports = [
    ./modules/default.nix
  ];
  home.stateVersion = "26.05";
}
