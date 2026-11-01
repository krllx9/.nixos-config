{ ... }:
{
  programs.helix = {
    enable = true;
    settings = {
      theme = "penumbra+";
      editor = {
        line-number = "relative";
        clipboard-provider = "wayland";
      };
    };
  };
}
