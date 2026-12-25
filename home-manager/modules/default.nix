{ ... }:
{
  imports = [
    ./fastfetch.nix
    ./shell.nix
    ./packages.nix
    ./terminal.nix
    ./editor.nix    
    ./xdg-settings.nix
    ./services.nix
    ./git.nix
    ./customization.nix
    ./ddnet.nix
  ];
}
