{
  description = "occupiednine220 system configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-master.url = "github:NixOS/nixpkgs/master";
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    millennium.url = "github:SteamClientHomebrew/Millennium?dir=packages/nix";

    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    sops-nix.url = "github:Mic92/sops-nix";
    helium-nix = {
      url = "github:AlvaroParker/helium-nix";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvidia = {
      url = "path:./nvidia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    swayfx = {
      url = "path:./swayfx";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    docker = {
      url = "path:./docker";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mpv = {
      url = "path:./mpv";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixcord = {
      url = "path:./nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvim = {
      url = "path:./nvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home = {
      url = "path:./home";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      nixpkgs-master,
      home-manager,
      spicetify-nix,
      sops-nix,
      nvidia,
      swayfx,
      docker,
      home,
      ...
    }@inputs:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {
          inherit inputs;
          unstable = import nixpkgs-unstable {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };
          master = import nixpkgs-master {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };
        };
        modules = [
          ./hosts/nixos/configuration.nix
          nvidia.nixosModules.default
          swayfx.nixosModules.default
          docker.nixosModules.default
          home-manager.nixosModules.default
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = {
              inherit inputs;
              unstable = import nixpkgs-unstable {
                system = "x86_64-linux";
                config.allowUnfree = true;
              };
              master = import nixpkgs-master {
                system = "x86_64-linux";
                config.allowUnfree = true;
              };
            };
            home-manager.users.occupiednine220 = home.homeModules.default;
            home-manager.sharedModules = [
              sops-nix.homeManagerModules.sops
            ];
          }
        ];
      };
    };
}
