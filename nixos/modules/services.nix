{ config, lib, ... }:

{
  services.gvfs.enable = true; 
  services.tumbler.enable = true;
  services.upower.enable = true;
  services.udisks2.enable = true;

  security.tpm2.enable = false;
  security.tpm2.pkcs11.enable = false;
  security.tpm2.tctiEnvironment.enable = false;
 
  # services.tlp = {
  #   enable = true;
  #   settings = {
  #     CPU_DRIVER_OPMODE_ON_AC = "active";
  #     CPU_DRIVER_OPMODE_ON_BAT = "active";
  #     CPU_ENERGY_PERF_POLICY_ON_AC = "balance_performance";
  #     CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_power";
  #     CPU_MIN_PERF_ON_AC = 0;
  #     CPU_MAX_PERF_ON_AC = 100;
  #     CPU_MIN_PERF_ON_BAT = 0;
  #     CPU_MAX_PERF_ON_BAT = 100;
  #     CPU_BOOST_ON_AC = 1;
  #     CPU_BOOST_ON_BAT = 1;
  #     RADEON_DPM_PERF_LEVEL_ON_AC = "auto";
  #     RADEON_DPM_PERF_LEVEL_ON_BAT = "auto";
  #     RADEON_DPM_STATE_ON_AC = "performance";
  #     RADEON_DPM_STATE_ON_BAT = "battery";
  #     PCIE_ASPM_ON_AC = "default";
  #     PCIE_ASPM_ON_BAT = "powersave";
  #     SOUND_POWER_SAVE_ON_AC = 1;
  #     SOUND_POWER_SAVE_ON_BAT = 1;
  #     WIFI_PWR_ON_AC = "off";
  #     WIFI_PWR_ON_BAT = "on";
  #     USB_AUTOSUSPEND = 1;
  #   };
  # };

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${config.programs.niri.package}/bin/niri-session";
        user = "asus";
      };
    };
  };

  services.pipewire.wireplumber.extraConfig."51-disable-autoswitch" = {
    "wireplumber.settings" = {
      "bluetooth.autoswitch-to-headset-profile" = false;
    };
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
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
