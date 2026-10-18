{
  config,
  inputs,
  lib,
  ...
}: let
  overlay = import "${inputs.nixvim}/lib/overlay.nix";
  lib' = lib.extend overlay;
in {
  nixos.modules.base = {
    users.users.lzabry = {
      packages = [
        config.flake.packages.x86_64-linux.pug
      ];
    };
  };

  flake.packages.x86_64-linux.pug =
    (
      lib'.nixvim.evalNixvim {
        system = "x86_64-linux";
        modules = [
          (nixvimArgs @ {pkgs, ...}: {
            plugins.lspconfig.enable = true;
            plugins.lsp-format.enable = true;
            lsp.servers.nixd = {
              enable = true;
              config = {
                settings.nixd.formatting.command = [(lib.getExe pkgs.alejandra)];
              };
            };
            plugins.tiny-inline-diagnostic = {
              enable = true;
              settings.options = {
                show_diags_only_under_cursor = false;
                add_messages.display_count = true;
                multilines.enabled = true;
              };
            };

            plugins.mini-files = {
              enable = true;
              settings.mappings = {
                go_in = "";
                go_in_plus = "l";
                synchronize = "<CR>";
              };
            };

            plugins.treesitter.enable = true;

            plugins.treesitter.highlight.enable = true;

            plugins.which-key.enable = true;

            clipboard.register = "unnamedplus";
            clipboard.providers.wl-copy.enable = true;

            opts = {
              number = true;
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

            lsp.keymaps = [
              {
                key = "[d";
                action = nixvimArgs.lib.nixvim.mkRaw ''
                  function()
                    vim.diagnostic.goto_prev({ float = false })
                  end
                '';
              }
              {
                key = "]d";
                action = nixvimArgs.lib.nixvim.mkRaw ''
                  function()
                    vim.diagnostic.goto_next({ float = false })
                  end
                '';
              }
              {
                key = "<leader>ca";
                lspBufAction = "code_action";
                options.desc = "Code action";
              }
              {
                key = "<leader>de";
                action = "<cmd>TinyInlineDiag enable<cr>";
                options.desc = "Enable diagnostics";
              }
              {
                key = "<leader>dd";
                action = "<cmd>TinyInlineDiag disable<cr>";
                options.desc = "Disable diagnostics";
              }
              {
                key = "<leader>td";
                action = "<cmd>TinyInlineDiag toggle<cr>";
                options.desc = "Toggle diagnostics";
              }
              {
                key = "<leader>tcd";
                action = "<cmd>TinyInlineDiag toggle_cursor_only<cr>";
                options.desc = "Toggle cursor-only diagnostics";
              }
              {
                key = "<leader>dr";
                action = "<cmd>TinyInlineDiag reset<cr>";
                options.desc = "Reset diagnostic options";
              }
            ];
          })
        ];
      }
    ).config.build.package;
}
