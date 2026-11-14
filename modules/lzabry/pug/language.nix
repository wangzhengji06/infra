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
        key = "<leader>ca";
        lspBufAction = "code_action";
        options.desc = "Code action";
      }
    ];
  };
}
