{ config, ... }: {
  programs.git = {
    enable = true;    

    signing = {
      key = "513AA2FAC426400E";
      signByDefault = true;
    };

    includes = [];

    settings = {
      user = {
        name = "Kirill Larionov";
        email = "weirdboot@noreply.codeberg.org";
      };

      init.defaultBranch = "main";
      pull.rebase = true;
      core.editor = "hx";
      
      url = {
        "git@github.com:".insteadOf = "https://github.com";
        "git@codeberg.org:".insteadOf = "https://codeberg.org";
      };
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false; 

    settings = {
      "github.com" = {
        IdentityFile = "${config.home.homeDirectory}/.ssh/id_ed25519_github";
        IdentitiesOnly = "yes";
      };
      "codeberg.org" = {
        IdentityFile = "${config.home.homeDirectory}/.ssh/id_ed25519_codeberg";
        IdentitiesOnly = "yes";
      };
      "*" = {
        ForwardAgent = "no";
      };
    };
  };
}
