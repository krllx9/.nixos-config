{ ... }:
{
  imports = [
    ./boot.nix
    ./network.nix
    ./locale.nix
    ./users.nix
    ./fonts.nix
    ./services.nix
    ./packages.nix
    ./desktop/desktop.nix
    ./hardware.nix
    ./stylix.nix
  ];
}
