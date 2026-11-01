{ ... }:

{
  networking.hostName = "nixos";

  networking.wireless.iwd.enable = true;
  networking.networkmanager = {
    enable = true;
    wifi.backend = "iwd";
  };

  networking.wireless.enable = false;
}
