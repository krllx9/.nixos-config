{ config, ... }: {
  programs.git = {
    enable = true;    

    signing = {
      key = "D40B1B66F3209D18";
      signByDefault = true;
    };

    includes = [];

    settings = {
      user = {
        name = "Kirill Larionov";
        email = "kirill.a.larionov@gmail.com";
      };

      init = {
        defaultBranch = "main";
        defaultObjectFormat = "sha256";
      };
      pull.rebase = true;
      core.editor = "hx";
      
      url = {
        "git@github.com:".insteadOf = "https://github.com";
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
      "*" = {
        ForwardAgent = "no";
      };
    };
  };
}
