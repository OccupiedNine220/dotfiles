{ ... }:

{
  qt = {
    enable = true;
    platformTheme.name = "qt6ct";
    style.name = "kvantum";
  };

  home.file.".config/Kvantum/kvantum.kvconfig".text = ''
    [General]
    theme=Kvantum-Tokyo-Night
  '';
}
