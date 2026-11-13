{ pkgs, ... }: {
  security.sudo.wheelNeedsPassword = false;
  users.users."asus" = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "video" "audio" "input" "dialout" "plugdev" ];
    shell = pkgs.nushell;
  };
}
