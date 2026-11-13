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
        background-color: #191d24;
      }
      #workspaces, #window, #clock, #battery, #pulseaudio, #network, #language, #backlight, #keyboard-state, #tray {
        padding: 4px 10px;
        margin: 4px 0px;
        color: #e5e9f0;
      }
      #workspaces {
        background-color: #242933;
        border-radius: 5px 0px 0px 5px;
        margin-left: 10px;
        padding-right: 4px;
      }
      #workspaces button {
        color: #81a1c1;
        padding: 0 5px;
      }
      #workspaces button.active {
        color: #88c0d0;
        font-weight: bold;
      }
      #workspaces button.urgent {
        color: #bf616a;
      }
      #window {
        background-color: #2e3440;
        border-radius: 0px 5px 5px 0px;
      }
      #network {
        background-color: #3d4d54;
        border-radius: 5px 0px 0px 5px;
      }
      #pulseaudio {
        background-color: #4b4752;
      }
      #backlight {
        background-color: #524d44;
      }
      #battery {
        background-color: #434f46;
      }
      #language {
        background-color: #3c4756;
      }
      #keyboard-state {
        background-color: #474151;
      }
      #keyboard-state label {
        margin-right: 6px;
      }
      #keyboard-state label:last-child {
        margin-right: 0;
      }
      #tray {
        background-color: #4e4246;
      }
      #clock {
        background-color: #4b3d44;
        border-radius: 0px 5px 5px 0px;
        margin-right: 10px;
      }
    '';
  };
}
