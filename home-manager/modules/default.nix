{ ... }:
{
  imports = [
    ./fastfetch/fastfetch.nix
    ./shell/shell.nix
    ./packages.nix
    ./terminal.nix
    ./editor.nix    
    ./launcher.nix
    ./bar.nix
    ./customization.nix
    ./services.nix
    ./git.nix
    ./wlogout.nix
    ./file_manager.nix
  ];
}
