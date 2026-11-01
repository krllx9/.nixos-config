{ pkgs, config, ... }:

{
  services.auto-cpufreq.enable = true;  
  services.gvfs.enable = true; 
  services.tumbler.enable = true; 
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${config.programs.niri.package}/bin/niri-session";
        user = "weirdboot";
      };
    };
  };
}
