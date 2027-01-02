{ pkgs, inputs, ... }:

let packages = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system}; in

{
  programs.umbriel = {
    enable = true;
    package = packages.umbriel;
    portalPackage = packages.xdg-desktop-portal-umbriel;
  };

  environment.systemPackages = with packages; [
    pollen-session
    pollen-desktop
    pollen-settings
    pollen-greeter
    pollen-calc
    luciole
  ];

  xdg.portal = {
    configPackages = [ packages.pollen-session ];
    extraPortals = [ packages.pollen-desktop packages.luciole ];
  };

  services.displayManager.sessionPackages = [ packages.pollen-session ];
  systemd.packages = [ packages.pollen-session ];
}

