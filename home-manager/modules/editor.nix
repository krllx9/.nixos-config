{ ... }:
{
  programs.helix = {
    enable = true;
    settings = {
      theme = "catppuccin_mocha";
      editor = {
        line-number = "relative";
        clipboard-provider = "wayland";
      };
    };
  };
}
