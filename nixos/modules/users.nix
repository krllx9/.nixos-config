{ pkgs, ... }: {
  security.sudo.wheelNeedsPassword = false;
  users.users."weirdboot" = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "video" "audio" "input" "dialout" "plugdev" ];
    shell = pkgs.nushell;
  };
}
