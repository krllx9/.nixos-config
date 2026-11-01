{ pkgs, ... }:
{
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
    config.common.default = [ "gnome" ];
  };
  programs.niri.enable = true;
  environment.etc."niri/config.kdl".source = ./config.kdl; 
}
