{
  description = "Neovim configuration (nixvim + LazyVim) as a standalone flake";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    { self, nixpkgs, nixvim }:
    {
      homeModules.default =
        { ... }:
        {
          imports = [
            nixvim.homeModules.nixvim
            ./module.nix
          ];
        };
      homeModules.nvim = self.homeModules.default;
    };
}
