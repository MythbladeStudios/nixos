{ inputs, pkgs, lib, username, ... }:

let
  xcur-thumbnailer = pkgs.writeShellApplication {
    name = "xcur-thumbnailer";
    runtimeInputs = [ pkgs.xcur2png ];
    text = ''
      input="$1"
      output="$2"
      frames=$(dirname "$output")

      xcur2png -q -c - -d "$frames" "$input"

      set -- "$frames"/*.png
      cp "$1" "$output"
    '';
  };
in

{
  imports = [ inputs.luciole.nixosModules.default ];

  programs.luciole.enable = true; # wip
  hjem.users.${username}.xdg.data.files."thumbnailers/xcur.thumbnailer".text = ''
    [Thumbnailer Entry]
    Exec=${lib.getExe xcur-thumbnailer} %i %o
    MimeType=image/x-xcursor;
  '';
}

