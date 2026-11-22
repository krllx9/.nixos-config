{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    brightnessctl
  ];
  programs.gpu-screen-recorder.enable = true;
}
