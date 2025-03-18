{...}: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    zplug = {
      enable = true;
      plugins = [
        {name = "zsh-users/zsh-autosuggestions";}
        {
          name = "sindresorhus/pure";
          tags = [as:theme depth:1];
        }
      ];
    };
    syntaxHighlighting.enable = true;
  };
}
