{...}: {
  programs.helix = {
    enable = true;
    defaultEditor = true;
    settings = {
      theme = "catppuccin_mocha";
      editor = {
        line-number = "relative";
        lsp.display-messages = true;
      };
    };
    languages.language = [
      {
        name = "python";
        language-servers = ["basedpyright"];
      }
    ];
  };
}
