{
  description = "mpv configuration as a standalone flake";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs =
    { self, nixpkgs }:
    {
      homeModules.mpv = ./module.nix;
      homeModules.default = self.homeModules.mpv;
    };
}
