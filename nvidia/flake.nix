{
  description = "NVIDIA 595.112.07 driver as a standalone flake";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      nixosModules.nvidia = ./module.nix;
      nixosModules.default = self.nixosModules.nvidia;

      packages = forAllSystems (system: {
        nvidia-x11 = nixpkgs.legacyPackages.${system}.callPackage ./package.nix { };
        default = self.packages.${system}.nvidia-x11;
      });

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-rfc-style);
    };
}
