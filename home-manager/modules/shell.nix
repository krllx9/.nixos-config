{ config, ... }: {
  programs.carapace = {
    enable = true;
    enableNushellIntegration = true;
  };

  programs.nushell = {
    enable = true;
    loadSessionVariables = true;

    configFile.text = ''
      $env.config.show_banner = false

      $env.config.completions = {
        algorithm: "prefix"
        quick: true
      }

      $env.config.highlight_resolved_externals = true

      def nrs [] {
        sudo nixos-rebuild switch --flake ($env.HOME | path join ".nixos-config")
      }

      if $nu.is-interactive { fastfetch }
    '';

    envFile.text = ''
      $env.EDITOR = "hx"
      $env.VISUAL = "hx"
      $env.PATH = ($env.PATH | prepend "${config.home.homeDirectory}/.cargo/bin")
      $env.PATH = ($env.PATH | prepend "${config.home.homeDirectory}/go/bin")
    '';
  };

  xdg.configFile."starship.toml".source = ../../assets/starship.toml;

  programs.starship = {
    enable = true;
    enableNushellIntegration = true; 
  };
}
