{ ... }: {
  home.sessionVariables = {
    CC = "clang";
    CXX = "clang++";
    EDITOR = "hx";
    BROWSER = "chromium";
  };
    
  imports = [
    ./modules/default.nix
  ];
  home.stateVersion = "26.05";
}
