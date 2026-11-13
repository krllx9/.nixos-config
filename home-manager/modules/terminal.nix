{ ... }:
{
  programs.foot = {
    enable = true;
    server.enable = false;
    settings = {
      main = {
        dpi-aware = "no";
        pad = "10x10";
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
