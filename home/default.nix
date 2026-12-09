{ inputs, ... }:

{
  imports = [
    ./session.nix
    ./sops.nix
    ./zsh.nix
    ./git.nix
    ./gtk.nix
    ./qt.nix
    ./xdg.nix
    ./caelestia.nix
    ./spicetify.nix
    ./packages.nix
    ./services.nix

    ./kitty.nix
    ./fastfetch.nix

    inputs.hyprland.homeModules.default
    inputs.mpv.homeModules.default
    inputs.nvim.homeModules.default
    inputs.nixcord.homeModules.default
    inputs.spicetify-nix.homeManagerModules.default
    inputs.caelestia-shell.homeManagerModules.default
  ];
}
