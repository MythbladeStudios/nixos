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

  programs.luciole.enable = true;

  hjem.users.${username}.xdg = {
    config.files."luciole/config.toml".text = ''
      [browser]
      view_mode = "grid"
      time_format = "12h"
      show_size_caption = true
      show_hidden = true
      always_show_tab_bar = false
      always_show_status_bar = true
      corner_radius_scale = 0.5
      single_click_location_edit = true
      hidden_last = true
      show_recent = false
      show_preview = false
      chooser_hidden_last = true
      chooser_show_hidden = true
      preview_width = 500
      show_accessed_column = true
      show_created_column = true
    '';

    data.files."thumbnailers/xcur.thumbnailer".text = ''
      [Thumbnailer Entry]
      Exec=${lib.getExe xcur-thumbnailer} %i %o
      MimeType=image/x-xcursor;
    '';
  };
}

