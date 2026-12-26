{ pkgs, ... }:
{
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gnome
      pkgs.xdg-desktop-portal-gtk
    ];
    config = {
      common.default = [ "gtk" ];
      niri = {
        default = [ "gnome" "gtk" ];
        "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
        "org.freedesktop.impl.portal.Screenshot" = [ "gnome" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
      };
    };
  };
  programs.niri.enable = true;
  environment.etc."niri/config.kdl".source = ../../assets/niri.kdl;
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  programs.dux-shell = {
    enable = true;
    systemd.enable = true; 
  };
  programs.dux-shell.excludePackages = [ pkgs.cava ];
}
