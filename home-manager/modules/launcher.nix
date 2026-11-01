{ pkgs, ... }:

{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "Rubik:style=Medium:size=12";
      
        terminal = "${pkgs.kitty}/bin/kitty"; 
      
        prompt = "❯   ";
        width = 40;
        lines = 10;
        tabs = 4;
        horizontal-pad = 20;
        vertical-pad = 16;
        inner-pad = 10;
        image-size-ratio = 0.5;
        line-height = 22;
        fields = "filename,name,generic";
      };
    
      colors = {
        background = "24273aff";      # Base
        text = "cad3f5ff";            # Text
        match = "ed8796ff";           # Maroon
        selection = "5b607eff";       # Surface2
        selection-text = "cad3f5ff";  # Text
        selection-match = "ed8796ff"; # Maroon
        border = "b7bdf8ff";          # Lavender
      };

      border = {
        width = 2;
        radius = 10;
      };
    };
  };
}
