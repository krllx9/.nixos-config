{ pkgs, config, lib, ... }:

{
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
        user = "asus";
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

  # services.postgresql = {
  #   enable = true;
  #   package = pkgs.postgresql;
  #   enableTCPIP = true;
  #   ensureDatabases = [ "asus" ];
  #   ensureUsers = [
  #     {
  #       name = "asus";
  #       ensureDBOwnership = true;
  #     }
  #   ];
  #   settings = {
  #     port = 5432;
  #     max_connections = 100;
  #     shared_buffers = "256MB";
  #   };
  #   authentication = pkgs.lib.mkOverride 10 ''
  #     local all all trust
  #     host  all all 127.0.0.1/32 scram-sha-256
  #     host  all all ::1/128       scram-sha-256
  #   '';
  # };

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
