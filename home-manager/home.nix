{ ... }: {
  home.sessionVariables = {
    CC = "clang";
    CXX = "clang++";
  };
    
  imports = [
    ./modules/default.nix
  ];
  home.stateVersion = "26.05";
}
