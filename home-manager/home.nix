{ ... }: {
  home.sessionVariables = {
    CC = "clang";
    CXX = "clang++";
    EDITOR = "hx";
    BROWSER = "chromium";
  };

  home.file."Pictures/Wallpapers".source = ../assets/wallpapers;
    
  imports = [
    ./modules/default.nix
  ];
  home.stateVersion = "26.05";
}
