{ ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Kirill";
        email = "occupiednine@proton.me";
      };
      alias = {
        c = "commit";
        co = "checkout";
        s = "status";
        ps = "push";
        pl = "pull";
        f = "fetch";
        a = "add";
      };
      init.defaultBranch = "main";
    };
    signing = {
      format = "ssh";
      key = "/home/occupiednine220/.ssh/id_ed25519.pub";
      signByDefault = true;
    };
  };
}
