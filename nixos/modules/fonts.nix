{ pkgs, ... }:

{
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      monospace = [ "JetBrains Mono" ];
      sansSerif = [ "Rubik" ];
    };
  };

  fonts.packages = with pkgs; [
    rubik
    font-awesome
    jetbrains-mono
  ];
}
