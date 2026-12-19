{ pkgs, ... }: {
  imports =
    [
      ./hardware-configuration.nix
      ./modules/default.nix
    ];

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc zlib zstd openssl curl libxml2 bzip2 libsodium
      libGL vulkan-loader libgbm libdrm
      wayland libxkbcommon
      libx11 libxcursor libxi libxrandr libxext libxrender libxcb libxscrnsaver
      alsa-lib libpulseaudio pipewire openal
      udev dbus glib gtk3 nss nspr fontconfig freetype libusb1 SDL2
    ];
  };

  nix.settings = {
    auto-optimise-store = true;
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  documentation = {
    enable = false;
    doc.enable = false;
    man.enable = false;
  };
 
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "26.05";
}
