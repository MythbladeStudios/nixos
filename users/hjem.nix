{ inputs, pkgs, username, dotfiles, ... }:

let cursor-theme = "windows-11-concept-cursors"; in

{
  imports = [
    inputs.hjem.nixosModules.default

    ./desktop-entries.nix
    ./user-dirs.nix
  ];

  hjem.clobberByDefault = true;
  hjem.users.${username} = {
    directory = "/home/${username}";

    packages = with pkgs; [
      adw-gtk3
      tela-circle-icon-theme
    ];

    files."Pictures/Wallpapers".source = "${dotfiles}/wallpapers";

    xdg.config.files = {
      "noctalia".source = "${dotfiles}/noctalia";
      "umbriel".source = "${dotfiles}/umbriel";
    };

    xdg.data.files = {
      "icons/${cursor-theme}-dark".source = "${dotfiles}/cursors/${cursor-theme}-dark";
      "icons/${cursor-theme}-light".source = "${dotfiles}/cursors/${cursor-theme}-light";
    };
  };
}

