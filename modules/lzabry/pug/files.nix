{lib, ...}: {
  pug.module = nixvimArgs: {
    plugins.mini-files = {
      enable = true;
      settings.mappings = {
        go_in = "";
        go_in_plus = "l";
        synchronize = "<CR>";
      };
    };

    keymaps =
      lib.concat [
        {
          key = "gf";
          action = ":e <cfile><CR>";
          options.desc = "file";
        }
      ]
      (lib.flip lib.mapAttrsToList
        {
          "." = "vim.api.nvim_buf_get_name(0)";
          "/" = "";
        }
        (
          key: openArg: {
            key = "<leader>${key}";
            action = nixvimArgs.lib.nixvim.mkRaw ''
              function()
                if vim.bo.filetype == "minifiles" then
                  MiniFiles.close()
                  return
                end

                MiniFiles.open(${openArg})
              end
            '';
            options.desc = "file manager";
          }
        ));
  };
}
