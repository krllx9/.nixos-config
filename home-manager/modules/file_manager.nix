{ pkgs, ... }:

{
  programs.superfile.enable = true;
  home.sessionVariables = {
    EDITOR = "${pkgs.helix}/bin/hx";
    VISUAL = "${pkgs.helix}/bin/hx";
  };
}
