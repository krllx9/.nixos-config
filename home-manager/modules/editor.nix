{ ... }:
{
  programs.helix = {
    enable = true;
    settings = {
      theme = "catppuccin_mocha";
      editor = {
        line-number = "relative";
        clipboard-provider = "wayland";
        idle-timeout = 15;
        completion-timeout = 15;
        end-of-line-diagnostics = "warning";
        inline-diagnostics = {
          cursor-line = "disable";
          other-lines = "disable";
        };
      };
    };
    languages = {
      language = [
        {
          name = "rust";
          auto-format = true;
        }
        {
          name = "go";
          auto-format = true;
        }
      ];
    };
  };
}
