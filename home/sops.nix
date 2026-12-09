{ ... }:

{
  sops.defaultSopsFile = ../secrets/jellyfin.yaml;
  sops.age.keyFile = "/home/occupiednine220/.config/sops/age/keys.txt";
}
