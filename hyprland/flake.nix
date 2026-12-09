{
  description = "Hyprland configuration as a standalone flake";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs =
    { self, nixpkgs }:
    {
      nixosModules.hyprland = ./nixos.nix;
      nixosModules.default = self.nixosModules.hyprland;

      homeModules.hyprland = ./home.nix;
      homeModules.default = self.homeModules.hyprland;
    };
}
