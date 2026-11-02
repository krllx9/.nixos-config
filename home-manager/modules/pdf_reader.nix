{ ... }:
{
  programs.zathura = {
    enable = true;
    options = {
      recolor = true;
      recolor-keeplight = true;

      font = "JetBrains Mono SemiBold 11"; 

      default-bg = "#24273a";          
      default-fg = "#f5e0dc";          
    
      recolor-lightcolor = "#24273a";
      recolor-darkcolor = "#ffffff";

      search-highlight = "#f5a97f";
      search-current-highlight = "#eed49f";
    };
  };
  
}
