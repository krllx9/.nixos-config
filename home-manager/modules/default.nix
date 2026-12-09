{ ... }:
{
  imports = [
    ./fastfetch/fastfetch.nix
    ./shell/shell.nix
    ./packages.nix
    ./terminal.nix
    ./editor.nix    
    ./xdg-settings.nix
    ./services.nix
    ./git.nix
    ./noctalia.nix
    ./customization.nix
  ];
}
