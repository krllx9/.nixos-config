{ config, pkgs, ... }: {
  programs.git = {
    enable = true;    

    signing = {
      key = "BEEB88907660146F";
      signByDefault = true;
    };

    settings = {
      user = {
        name = "Kirill Larionov";
        email = "345789758+weirdboot@users.noreply.github.com";
      };

      init = {
        defaultBranch = "main";
      };

      pull = {
        rebase = true;
      };

      core = {
        editor = "hx";
      };

      url = {
        "git@github.com:" = {
          insteadOf = "https://github.com";
        };
      };
    };
  };
}
