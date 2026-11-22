{ pkgs, ... }: {
  services.gpg-agent = {
    enable = true;
    enableSshSupport = true;
    pinentry.package = pkgs.pinentry-gnome3;
  };

  services.polkit-gnome.enable = true;
  services.arrpc.enable = true;

  services.mako = {
    enable = true;
  
    settings = {
      border-size = 2;
      border-radius = 8;
      padding = "15";
      margin = "10,10";
      default-timeout = 5000;
      layer = "overlay";
      anchor = "top-right";
    };
  };
}
