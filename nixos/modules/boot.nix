{ pkgs, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.initrd.systemd.tpm2.enable = false;

  boot = {
    kernelParams = [
      "amd_pstate=active"
      "amdgpu.panel_power_savings=1"
      "quiet"
      "boot.shell_on_fail"
      "loglevel=3"
      "rd.systemd.show_status=false"
    ];
  };
}
