{ config, ... }: {
  programs.carapace = {
    enable = true;
    enableNushellIntegration = true;
  };

  programs.nushell = {
    enable = true;
    loadSessionVariables = true;

    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake ~/.nixos-config";
    };
          
    configFile.text = ''
      $env.config.show_banner = false
      
      $env.config.completions = {
        algorithm: "prefix"
        quick: true
      }
      
      $env.config.highlight_resolved_externals = true
      
      if $nu.is-interactive { fastfetch }
    '';

    envFile.text = ''
      $env.EDITOR = "hx"
      $env.VISUAL = "hx"
      $env.PATH = ($env.PATH | prepend "${config.home.homeDirectory}/.cargo/bin")
      $env.PATH = ($env.PATH | prepend "${config.home.homeDirectory}/go/bin")
    '';
  };

  xdg.configFile."starship.toml".source = ./theme.toml;

  programs.starship = {
    enable = true;
    enableNushellIntegration = true; 
  };
}
