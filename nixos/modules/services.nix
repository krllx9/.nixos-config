{ pkgs, config, lib, ... }:

{
  services.auto-cpufreq.enable = true;  
  services.gvfs.enable = true; 
  services.tumbler.enable = true; 
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${config.programs.niri.package}/bin/niri-session";
        user = "weirdboot";
      };
    };
  };
  documentation.man.cache.enable = false;
  services.nscd.enable = false;
  system.nssModules = lib.mkForce [];
  systemd.services.NetworkManager-wait-online.enable = false;
  systemd.oomd.enable = false;
  systemd.services.ModemManager.enable = false;
  services.logind.settings.Login.HandlePowerKey = "ignore";
  services.journald.settings.Journal = {
    SystemMaxUse = "100M";
    RuntimeMaxUse = "50M";
  };
}
