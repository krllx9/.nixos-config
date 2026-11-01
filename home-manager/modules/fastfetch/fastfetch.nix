{ pkgs, ... }:
{
  programs.fastfetch = {
    enable = true;
  };

  xdg.configFile."fastfetch/config.jsonc".text = ''
    {
        "$schema": "https://github.com",
        "logo": {
            "source": "/home/weirdboot/.nixos-config/home-manager/modules/fastfetch/lily.png",
            "type": "kitty-direct",
            "height": 12,
            "width": 19,
            "padding": {
                "top": 1,
                "left": 2,
                "right": 3,
                "bottom": 2
            }
        },
        "display": {
            "separator": " -> "
        },
        "modules": [
            "break",
            "break",
            {
                "type": "title",
                "keyWidth": 10,
                "format": "         {6}{7}{8}"
            },
            {
                "type": "custom",
                "format": " ─────────────────────────── "
            },
            {
                "type": "kernel",
                "key": "\uf17c ",
                "keyColor": "yellow"
            },
            {
                "type": "wm",
                "key": " ",
                "keyColor": "blue"
            },
            {
                "type": "shell",
                "key": "\uf120 ",
                "keyColor": "yellow"
            },
            {
                "type": "terminal",
                "key": "🖥  ",
                "keyColor": "blue"
            },
            {
                "type": "memory",
                "key": "\uf2db ",
                "keyColor": "magenta",
                "format": "{1} / {2}"
            },
            {
                "type": "uptime",
                "key": " ",
                "keyColor": "green"
            },
            {
                "type": "custom",
                "format": " ─────────────────────────── "
            },
            {
                "type": "custom",
                "format": "   \u001b[31m  \u001b[32m  \u001b[33m  \u001b[34m  \u001b[35m  \u001b[36m  \u001b[37m  \u001b[90m "
            },
            "break"
        ]
    }
  '';
}
