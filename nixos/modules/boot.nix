{ pkgs, ... }: {
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    kernelPackages = pkgs.linuxPackages_latest;

    initrd = {
      kernelModules = [ "amdgpu" ];
      systemd.tpm2.enable = false;
    };

    consoleLogLevel = 3;
    kernelParams = [
      "amd_pstate=active"
      "amdgpu.panel_power_savings=1"
      "loglevel=3"
      "udev.log_priority=3"
      "rd.systemd.show_status=auto"
      "boot.shell_on_fail"
    ];
  };
}
