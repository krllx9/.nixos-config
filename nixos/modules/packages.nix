{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    brightnessctl
  ];
  programs.gpu-screen-recorder.enable = true;
  programs.throne = {
    enable = true;
    tunMode.enable = true;
  }; 
}
