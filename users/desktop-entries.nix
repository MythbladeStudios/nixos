{ username, ... }: {

  hjem.users.${username}.xdg.data.files = {
    # hide apps in noctalia's launcher
    "applications/btop.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=btop++
      NoDisplay=true
    '';

    "applications/blueman-manager.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=blueman-manager
      NoDisplay=true
    '';

    "applications/dev.noctalia.Noctalia.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=Noctalia
      NoDisplay=true
    '';

    # sort apps correctly ;p
    "applications/com.moulberry.pandoralauncher.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Categories=Game;
      Name=Pandora Launcher
      Comment=Unofficial Minecraft Launcher
      Exec=pandora_launcher
      Icon=pandora_launcher
    '';

    "applications/steam.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Categories=Game;
      Comment=Application for managing and playing games on Steam
      Name=Steam
      Exec=steam %U
      Icon=steam
    '';
  };
}

