{ ... }:
{
  programs.foot = {
    enable = true;
    server.enable = false;
    settings = {
      main = {
        dpi-aware = "no";
        pad = "10x10";
        font = "JetBrainsMono Nerd Font:size=13:weight=semibold";
        include = "~/.config/foot/themes/noctalia";
      };

      bell = {
        urgent = "no";
        notify = "no";
        visual = "no";
        command-focused = "no";
      };

      csd = {
        preferred = "none";
        size = 0;
      };
    };
  };
}
