{
  pug.module = nixvimArgs: let
    inherit (nixvimArgs.lib) nixvim;
  in {
    plugins.none-ls = {
      enable = true;
      sources.formatting.nix_flake_fmt.enable = true;
    };

    extraConfigLuaPre = ''
      vim.api.nvim_create_augroup("FormatOnSave", { clear = true })
    '';

    extraConfigLua = ''
      local function smart_format()
        local bufnr = vim.api.nvim_get_current_buf()

        local function is_none_ls(client)
          return client.name == "null-ls"
        end

        local function is_nix_flake_fmt_available()
          -- Sources can remain registered after switching to another project.
          if not vim.fs.root(bufnr, "flake.nix") then return false end

          local null_ls = require("null-ls")
          local sources = require("null-ls.sources")
          local matches = null_ls.get_source({ name = "nix flake fmt" })
          if #matches == 0 then return false end

          return sources.is_available(matches[1], vim.bo[bufnr].filetype)
        end

        if is_nix_flake_fmt_available() then
          local none_ls_clients = vim.lsp.get_clients({
            bufnr = bufnr,
            name = "null-ls",
            method = "textDocument/formatting",
          })

          if #none_ls_clients > 0 then
            vim.lsp.buf.format({
              bufnr = bufnr,
              filter = is_none_ls,
              async = false,
              timeout_ms = 15000,
            })
            return
          end
        end

        local other_clients = vim.tbl_filter(function(client)
          return not is_none_ls(client)
        end, vim.lsp.get_clients({
          bufnr = bufnr,
          method = "textDocument/formatting",
        }))

        if #other_clients == 0 then return end

        vim.lsp.buf.format({
          bufnr = bufnr,
          filter = function(client) return not is_none_ls(client) end,
          async = false,
          timeout_ms = 5000,
        })
      end

      vim.api.nvim_create_user_command("Format", smart_format, {})
    '';

    autoCmd = [
      {
        event = ["BufWritePre"];
        group = "FormatOnSave";
        pattern = "*";
        callback = nixvim.mkRaw ''
          function()
            if vim.g.format_on_save_enabled ~= false then
              pcall(vim.cmd, 'Format')
            end
          end
        '';
      }
    ];

    keymaps = [
      {
        mode = "n";
        key = "<leader>tf";
        action = nixvim.mkRaw ''
          function()
            if vim.g.format_on_save_enabled == nil then
              vim.g.format_on_save_enabled = true
            end

            vim.g.format_on_save_enabled = not vim.g.format_on_save_enabled
            vim.notify("Format on save: " .. (vim.g.format_on_save_enabled and "ON" or "OFF"))
          end
        '';
        options = {
          desc = "Toggle format on save";
          silent = true;
        };
      }
      {
        key = "<space>f";
        mode = ["n" "v"];
        action = "<cmd>Format<cr>";
        options.desc = "Format (flake formatter, fallback LSP)";
      }
    ];
  };
}
