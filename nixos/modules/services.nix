{ pkgs, config, lib, ... }:

{
  services.auto-cpufreq.enable = true;  
  services.gvfs.enable = true; 
  services.tumbler.enable = true;
  services.power-profiles-daemon.enable = false;
  services.tlp.enable = true;
  services.tlp.settings = {
    CPU_SCALING_GOVERNOR_ON_AC = "";
    CPU_SCALING_GOVERNOR_ON_BAT = "";
    CPU_ENERGY_PERF_POLICY_ON_AC = "";
    CPU_ENERGY_PERF_POLICY_ON_BAT = "";
    DISK_DEVICES = "nvme0n1 sda";
    DISK_APM_LEVEL_ON_AC = "254 254";
    DISK_APM_LEVEL_ON_BAT = "128 128";
    USB_AUTOSUSPEND = 1;
    WIFI_PWR_ON_AC = "off";
    WIFI_PWR_ON_BAT = "on";
  };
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
