{ pkgs, ... }: {
  programs.wlogout = {
    enable = true;
    
    layout = [
      {
        label = "suspend";
        action = "systemctl suspend";
        text = "SUSPEND";
        keybind = "s";
      }
      {
        label = "shutdown";
        action = "systemctl poweroff";
        text = "SHUTDOWN";
        keybind = "u";
      }
      {
        label = "reboot";
        action = "systemctl reboot";
        text = "REBOOT";
        keybind = "r";
      }
    ];

    # style = ''
    #   * {
    #     background-image: none;
    #     box-shadow: none;
    #   }

    #   window {
    #     background-color: rgba(36, 39, 58, 0.90);
    #   }

    #   button {
    #     font-family: "JetBrainsMono Nerd Font", sans-serif;
    #     font-size: 14px;
    #     border-radius: 8px;
    #     border-color: #8aadf4;
    #     text-decoration-color: #cad3f5;
    #     color: #cad3f5;
    #     background-color: #1e2030;
    #     border-style: solid;
    #     border-width: 1px;
    #     background-repeat: no-repeat;
    #     background-position: center;
    #     background-size: 25%;
    #     margin: 10px;
    #   }

    #   button:focus, button:active, button:hover {
    #     background-color: rgb(53, 57, 75);
    #     border-color: #b4befe;
    #     outline-style: none;
    #   }

    #   #suspend {
    #       background-image: url("${pkgs.wlogout}/share/wlogout/icons/suspend.png");
    #   }
    #   #shutdown {
    #       background-image: url("${pkgs.wlogout}/share/wlogout/icons/shutdown.png");
    #   }
    #   #reboot {
    #       background-image: url("${pkgs.wlogout}/share/wlogout/icons/reboot.png");
    #   }
    # '';
  };
}
