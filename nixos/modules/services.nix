{ config, lib, username, ... }: {
  services.gvfs.enable = true; 
  services.tumbler.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
  services.udisks2.enable = true;

  security.tpm2.enable = false;
  security.tpm2.pkcs11.enable = false;
  security.tpm2.tctiEnvironment.enable = false;
 
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${config.programs.niri.package}/bin/niri-session";
        user = username;
      };
    };
  };

  services.pipewire.wireplumber.extraConfig."99-block-mic-volume" = {
    "access.rules" = [
      {
        matches = [
          { "application.process.binary" = "electron"; }
          { "application.process.binary" = "vesktop"; }
          { "application.process.binary" = "chromium"; }
        ];
        actions = {
          update-props = {
            "default_permissions" = "rx";
          };
        };
      }
    ];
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
