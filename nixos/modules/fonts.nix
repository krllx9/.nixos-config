{ pkgs, ... }:

{
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      monospace = [ "Cascadia Code" ];
      sansSerif = [ "Rubik" ];
    };
  };

  fonts.packages = with pkgs; [
    cascadia-code
    rubik
    font-awesome
    jetbrains-mono
  ];
}
