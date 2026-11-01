{ pkgs, ... }: {
  services.gpg-agent = {
    enable = true;
    enableSshSupport = true;
    pinentry.package = pkgs.pinentry-gnome3;
  };

  services.mako = {
    enable = true;
  
    settings = {
      font = "Rubik Medium 10";
      background-color = "#24273add";
      text-color = "#cad3f5";
      border-color = "#b7bdf8";
      progress-color = "#363a4f";
      border-size = 2;
      border-radius = 8;
      padding = "15";
      margin = "10,10";
      default-timeout = 5000;
      layer = "overlay";
      anchor = "top-right";

      "urgency=low" = {
        border-color = "#a6da95";
        text-color = "#cad3f5";
      };

      "urgency=high" = {
        border-color = "#ed8796";
        text-color = "#ed8796";
        default-timeout = 0;
      };
    };
  };
}
