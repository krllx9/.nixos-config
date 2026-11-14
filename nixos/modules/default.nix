{ ... }:
{
  imports = [
    ./boot.nix
    ./network.nix
    ./locale.nix
    ./users.nix
    ./services.nix
    ./packages.nix
    ./desktop/desktop.nix
    ./hardware.nix
    ./customization.nix
  ];
}
