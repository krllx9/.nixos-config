{ pkgs, ... }: {
  home.sessionVariables = {
    CC = "clang";
    CXX = "clang++";
    ORT_DYLIB_PATH = "${pkgs.onnxruntime}/lib/libonnxruntime.so";
  };
    
  imports = [
    ./modules/default.nix
  ];
  home.stateVersion = "26.05";
}
