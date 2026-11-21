{lib, ...}: {
  pug.module = {pkgs, ...}: {
    plugins = {
      lspconfig.enable = true;
      treesitter.enable = true;
      treesitter.highlight.enable = true;
    };

    lsp.servers.nixd = {
      enable = true;
      config = {
        settings.nixd.formatting.command = [(lib.getExe pkgs.alejandra)];
      };
    };

    lsp.keymaps = [
      {
        key = "gd";
        mode = "n";
        lspBufAction = "definition";
        options.desc = "Go to definition";
      }
      {
        key = "<leader>ca";
        lspBufAction = "code_action";
        options.desc = "Code action";
      }
    ];
  };
}
