{
  description = "Home-manager";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs =
    { self, nixpkgs }:
    {
      homeModules.default = ./default.nix;
      homeModules.home = self.homeModules.default;
    };
}
