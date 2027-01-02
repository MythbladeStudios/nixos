{ 
  inputs = {

    disko = { # partitions
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hjem = { # fuck yeah, no more homemanager :p
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs = {
      url = "github:nixos/nixpkgs/nixos-26.11";
    };

    noctalia-greeter = { # will replace with pollen's login manager
      url = "github:noctalia-dev/noctalia-greeter";
    };

    pollen = { # noctalia stack
      url = "github:noctalia-dev/pollen";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    proton-cachyos = {
      url = "github:Daaboulex/proton-cachyos-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sonora = { # music player
      url = "github:sonorahq/sonora/stable";
    };

    yeetmouse = { # better mouse accel
      url = "github:MythbladeStudios/YeetMouse?dir=nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, ... }@inputs: {
    nixosConfigurations = nixpkgs.lib.genAttrs [ "atelier-01" "voyageur-02" ] (hostName:
      nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit inputs;
          username = "mythblade";
          dotfiles = "/etc/nixos/users/dotfiles";
        };

        modules = [
          ./modules/system/configuration.nix
          ./hosts/${hostName}/configuration-overrides.nix
          ./users/hjem.nix
        ];
      }
    );
  };
}

