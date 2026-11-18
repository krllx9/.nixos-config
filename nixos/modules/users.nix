{ pkgs, ... }: {
  security.sudo.wheelNeedsPassword = false;
  security.polkit.enable = true;
  users.users."asus" = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "video" "audio" "input" "dialout" "plugdev" ];
    shell = pkgs.nushell;
  };
}
