{ pkgs, ... }:

{
  security.sudo.wheelNeedsPassword = false;
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      fastfetch
    '';
  };
  users.users."weirdboot" = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "video" "audio" "input" ];
    shell = pkgs.fish;
  };
}
