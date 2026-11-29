{ pkgs, ... }: {
  security.sudo.wheelNeedsPassword = false;
  security.polkit.enable = true;
  security.rtkit.enable = true;

  virtualisation.docker.enable = true;
  
  users.users."asus" = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "video" "audio" "input" "dialout" "plugdev" "docker" ];
    shell = pkgs.nushell;
  };
}
