{ pkgs, ... }:
let
  taterclient-wayland = pkgs.symlinkJoin {
    name = "taterclient-ddnet-wayland";
    paths = [ pkgs.taterclient-ddnet ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      for b in $out/bin/*; do
        wrapProgram "$b" --set SDL_VIDEODRIVER wayland
      done

      for f in $out/share/applications/*.desktop; do
        cp --remove-destination "$(readlink -f "$f")" "$f"
        sed -i "s|${pkgs.taterclient-ddnet}|$out|g" "$f"
      done
    '';
  };
in
{
  home.packages = [ taterclient-wayland ];
}
