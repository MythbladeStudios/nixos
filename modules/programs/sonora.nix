{ inputs, username, ... }: {

  imports = [ inputs.sonora.nixosModules.default ];

  programs.sonora.enable = true;

  programs.sonora.settings = {
    appearance.theme = "noctalia";
    appearance.rounding = "subtle";

    general.font = "Adwaita Sans";
    general.close_to_tray = true;

    library.folders = [ "/home/${username}/Music/Vibin'" ];
    player_bar.time_left = true;
  };

  programs.sonora.settings.discord = {
    name = "music";
    presence = true;
    provider_button = false;
    sonora_button = false;
  };

  programs.sonora.settings.visualizer = {
    style = "bars";
    screens.cover = true;
    screens.lyrics = true;
    screens.queue = true;
  };
}

