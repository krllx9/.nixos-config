{ ... }: {
  programs.waybar = {
    enable = true;
    settings = [
      {
        layer = "top";
        position = "top";
        height = 26;
        spacing = 4;
        modules-left = [ "niri/workspaces" "niri/window" ];
        modules-right = [ "network" "pulseaudio" "backlight" "keyboard-state" "battery" "niri/language" "tray" "clock" ];
        "niri/workspaces" = {
          disable-scroll = true;
          all-outputs = false;
        };
        "niri/window" = {
          max-length = 60;
        };
        "niri/language" = {
          format-en = "US";
          format-ru = "RU";
        };
        clock = {
          format = "{:%H:%M %d.%m}";
          tooltip-format = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
          format-alt = "{:%Y-%m-%d}";
        };
        tray = {
          spacing = 8;
        };
        keyboard-state = {
          numlock = true;
          capslock = true;
          format = "{name} {icon}";
          format-icons = {
            locked = "";
            unlocked = "";
          };
        };
        backlight = {
          format = "{percent}%";
          format-icons = [ ];
        };
        battery = {
          states = {
            warning = 30;
            critical = 15;
          };
          format = "{capacity}% {icon}";
          format-charging = "{capacity}% ";
          format-plugged = "{capacity}% ";
          format-alt = "{time} {icon}";
          format-icons = [ "" "" "" "" "" ];
        };
        network = {
          format-wifi = "{essid} ({signalStrength}%) ";
          format-ethernet = "{ipaddr}/{cidr} ";
          tooltip-format = "{ifname} via {gwaddr} ";
          format-linked = "{ifname} (No IP) ";
          format-disconnected = "Disconnected ⚠";
          on-click = "kitty --command nmtui";
        };
        pulseaudio = {
          format = "{volume}% {icon} {format_source}";
          format-bluetooth = "{volume}% {icon} {format_source}";
          format-bluetooth-muted = " {icon} {format_source}";
          format-muted = " {format_source}";
          format-source = "{volume}% ";
          format-source-muted = "";
          format-icons = {
            headphone = "";
            hands-free = "";
            headset = "";
            phone = "";
            portable = "";
            car = "";
            default = [ "" "" "" ];
          };
          on-click = "pavucontrol";
        };
      }
    ];
    style = ''
      * {
        border: none;
        border-radius: 0;
        font-family: Rubik Medium;
        font-size: 14px;
        min-height: 0;
      }
      #waybar {
        background-color: #1e1e2e; /* Catppuccin Frappe Base */
      }
      #workspaces, #window, #clock, #battery, #pulseaudio, #network, #language, #backlight, #keyboard-state, #tray {
        background-color: #414559; /* Catppuccin Frappe Surface1 */
        padding: 4px 10px;
        margin: 4px 0px;
        color: #c6d0f5; /* Catppuccin Frappe Text */
      }
      #workspaces {
        border-radius: 5px 0px 0px 5px;
        margin-left: 10px;
        padding-right: 4px;
      }
      #workspaces button {
        color: #b5bfe2; /* Catppuccin Frappe Subtext1 */
        padding: 0 5px;
      }
      #workspaces button.active {
        color: #8ca0f3; /* Catppuccin Frappe Blue */
        font-weight: bold;
      }
      #workspaces button.urgent {
        color: #e78284; /* Catppuccin Frappe Red */
      }
      #window {
        border-radius: 0px 5px 5px 0px;
      }
      #network {
        border-radius: 5px 0px 0px 5px;
      }
      #clock {
        border-radius: 0px 5px 5px 0px;
        margin-right: 10px;
      }
    '';
  };
}
