{
  description = "SwayFX config";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs =
    { self, nixpkgs }:
    {
      nixosModules.swayfx = ./nixos.nix;
      nixosModules.default = self.nixosModules.swayfx;

      homeModules.swayfx = ./home.nix;
      homeModules.default = self.homeModules.swayfx;
    };
}
