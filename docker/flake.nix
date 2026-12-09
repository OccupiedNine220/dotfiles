{
  description = "Docker and OCI containers as a standalone flake";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs =
    { self, nixpkgs }:
    {
      nixosModules.docker = ./module.nix;
      nixosModules.default = self.nixosModules.docker;
    };
}
