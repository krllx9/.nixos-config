{ pkgs, ... }: {
  services.ollama = {
    enable = true;
    syncModels = true;
    package = pkgs.ollama-cpu;
    loadModels = [
      "qwen2.5-coder:3b"
      "sam860/lucy:Q5_K_M"
    ];
    environmentVariables = {
      OLLAMA_KEEP_ALIVE = "60m";
      OLLAMA_MAX_LOADED_MODELS = "2";
    };
  };

  services.nextjs-ollama-llm-ui = {
    enable = true;
    hostname = "127.0.0.1";
    port = 3000;
    ollamaUrl = "http://127.0.0.1:11435";
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/ollama-web 0755 root root -"
    "d /var/lib/ollama-web/.local 0755 root root -"
    "d /var/lib/ollama-web/.local/pipx 0755 root root -"
    "d /var/lib/ollama-web/.local/bin 0755 root root -"
  ];

  systemd.services.ollama-web = {
    description = "Ollama Web Search Proxy (oweb)";
    after = [ "network.target" "ollama.service" ];
    wants = [ "ollama.service" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      Type = "simple";
      Environment = [
        "HOME=/var/lib/ollama-web"
        "PIPX_HOME=/var/lib/ollama-web/.local/pipx"
        "PIPX_BIN_DIR=/var/lib/ollama-web/.local/bin"
        "PIPX_DEFAULT_PYTHON=${pkgs.python3}/bin/python3"
      ];
      ExecStartPre = "${pkgs.pipx}/bin/pipx install ollama-web";
      ExecStart = "/var/lib/ollama-web/.local/bin/ollama-web --proxy --port 11435 -m sam860/lucy:Q5_K_M";
      Restart = "on-failure";
      RestartSec = 10;
      User = "root";
      Group = "root";
    };
  };
}
