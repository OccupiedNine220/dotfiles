{
  description = "nixcord configuration as a standalone flake";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  inputs.nixcord.url = "github:FlameFlag/nixcord";
  inputs.nixcord.inputs.nixpkgs.follows = "nixpkgs";

  outputs =
    { self, nixpkgs, nixcord }:
    {
      homeModules.nixcord =
        { ... }:
        {
          imports = [
            nixcord.homeModules.nixcord
            ./module.nix
          ];
        };
      homeModules.default = self.homeModules.nixcord;
    };
}
