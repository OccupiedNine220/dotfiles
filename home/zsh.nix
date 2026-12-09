{ ... }:

{
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "sudo"
        "history-substring-search"
        "aliases"
        "gh"
        "kitty"
      ];
      theme = "agnoster";
    };
    shellAliases = {
      g = "git";
      nixr = "sudo nixos-rebuild switch";
      nv = "nvim";
      snv = "sudo nvim";
      amn = "sudo AmneziaVPN-service";
      s = "sudo";
      fetch = "fastfetch";
      py = "python";
      pi = "echo 3,14159265359";
      c = "clear";
      bt = "btop";
      grok = "(( RANDOM % 2 == 0 )) && echo 'This is true' || echo 'This is not true'";
    };
  };
}
