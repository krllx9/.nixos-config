{ ... }:
{
  programs.helix = {
    enable = true;
    settings = {
      # theme = "catppuccin_mocha";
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

  programs.zed-editor = {
    enable = true;
    extensions = [ "nix" "html" "go" "sql" "material-icon-theme" "git-firefly" "rust" "toml" ];
    userSettings = {
      theme = "Everforest Dark Hard (material)";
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
        font_family = "JetBrainsMono NF SemiBold";
        font_size = 15.5;
        font_weight = 550;
        env = {
          TERM = "kitty";
        };
      };

      relative_line_numbers = "enabled";
      line_height = "comfortable";

      ui_font_family = "Rubik";
      ui_font_size = 15.5;
      ui_font_weight = 500;

      buffer_font_family = "JetBrainsMono NF";
      buffer_font_size = 16.5;
      buffer_font_weight = 550;
    };
  };
}
