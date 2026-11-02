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
  programs.zed-editor = {
    enable = true;
    extensions = [ "nix" "rust" "toml" "html" "go" "sql" "serendipity" "material-icon-theme" ];
    userSettings = {
      theme = "Serendipity Sunset";
      icon_theme = "Material Icon Theme";
      
      hour_format = "hour24";
      auto_update = false;
      assistant.enabled = false;

      telemetry = {
        diagnostics = false;
        metrics = false;
      };

      session = {
        trust_all_worktrees = true;
      };
      
      shell = "system";
      terminal = {
        font_family = "Cascadia Code NF";
        font_size = 15;
        env = {
          TERM = "kitty";
        };
      };

      helix_mode = true;
      
      relative_line_numbers = "enabled";
      line_height = "comfortable";

      ui_font_family = "Rubik";
      ui_font_size = 14;
      ui_font_weight = 500;

      buffer_font_family = "Cascadia Code NF";
      buffer_font_size = 16;
      buffer_font_weight = 550;
    };
  };
}
