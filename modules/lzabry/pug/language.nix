{lib, ...}: {
  pug.module = {pkgs, ...}: {
    plugins.lspconfig.enable = true;
    plugins.lsp-format.enable = true;
    lsp.servers.nixd = {
      enable = true;
      config = {
        settings.nixd.formatting.command = [(lib.getExe pkgs.alejandra)];
      };
    };

    plugins.treesitter.enable = true;

    plugins.treesitter.highlight.enable = true;

    lsp.keymaps = lib.mkOrder 2 [
      {
        key = "<leader>ca";
        lspBufAction = "code_action";
        options.desc = "Code action";
      }
    ];
  };
}
