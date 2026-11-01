{
  pug.module = {
    plugins.treesitter-context.enable = true;
    keymaps = [
      {
        mode = "n";
        key = "<leader>tc";
        action = "<CMD>TSContext toggle<CR>";
      }
    ];
  };
}
