{lib, ...}: {
  users.lzabry.home.gui = homeManagerArgs @ {pkgs, ...}: {
    options.wayland.windowManager.hyprland.mod = lib.mkOption {
      type = lib.types.str;
      default = "SUPER";
    };
    config = let
      inherit (homeManagerArgs.config.wayland.windowManager.hyprland) mod;
      hjkl = mods: f:
        {
          h = "l";
          j = "d";
          k = "u";
          l = "r";
        }
        |> lib.mapAttrsToList (k: d: {
          _args = [
            "${mods} + ${k}"
            (f d)
          ];
        });
    in {
      wayland.windowManager.hyprland = {
        enable = true;
        plugins = [pkgs.hyprlandPlugins.hy3];

        settings = {
          config = {
            general = {
              layout = "hy3";
              resize_on_border = true;
            };
            plugin.hy3.tab_first_window = true;
          };

          bind = lib.concatLists [
            [
              {
                _args = [
                  "${mod} + SHIFT + CTRL + q"
                  (lib.generators.mkLuaInline ''hl.dsp.exit()'')
                ];
              }
              {
                _args = [
                  "${mod} + SHIFT + q"
                  (lib.generators.mkLuaInline ''hl.plugin.hy3.kill_active()'')
                ];
              }
              {
                _args = [
                  "${mod} + f"
                  (lib.generators.mkLuaInline ''hl.dsp.window.fullscreen({ mode = "maximized" })'')
                ];
              }
              {
                _args = [
                  "${mod} + SHIFT + f"
                  (lib.generators.mkLuaInline ''hl.dsp.window.fullscreen({ mode = "fullscreen" })'')
                ];
              }
              {
                _args = [
                  "${mod} + tab"
                  (lib.generators.mkLuaInline ''hl.plugin.hy3.toggle_focus_layer()'')
                ];
              }
              {
                _args = [
                  "${mod} + s"
                  (lib.generators.mkLuaInline ''hl.plugin.hy3.make_group("h")'')
                ];
              }
              {
                _args = [
                  "${mod} + v"
                  (lib.generators.mkLuaInline ''hl.plugin.hy3.make_group("v")'')
                ];
              }
              {
                _args = [
                  "${mod} + t"
                  (lib.generators.mkLuaInline ''hl.plugin.hy3.make_group("tab")'')
                ];
              }
              {
                _args = [
                  "${mod} + a"
                  (lib.generators.mkLuaInline ''hl.plugin.hy3.change_focus("raise")'')
                ];
              }
              {
                _args = [
                  "${mod} + SHIFT + a"
                  (lib.generators.mkLuaInline ''hl.plugin.hy3.change_focus("lower")'')
                ];
              }
              {
                _args = [
                  "${mod} + r"
                  (lib.generators.mkLuaInline ''hl.plugin.hy3.change_group("opposite")'')
                ];
              }
              {
                _args = [
                  "${mod} + SHIFT + tab"
                  (lib.generators.mkLuaInline ''hl.dsp.window.float()'')
                ];
              }
              {
                _args = [
                  "mouse_down"
                  (lib.generators.mkLuaInline ''hl.plugin.hy3.focus_tab({ direction = "l", mouse = "require_hovered" })'')
                  {non_consuming = true;}
                ];
              }
              {
                _args = [
                  "mouse_up"
                  (lib.generators.mkLuaInline ''hl.plugin.hy3.focus_tab({ direction = "r", mouse = "require_hovered" })'')
                  {non_consuming = true;}
                ];
              }
            ]

            (hjkl "${mod}" (d: lib.generators.mkLuaInline ''hl.plugin.hy3.move_focus("${d}")''))
            (hjkl "${mod} + CONTROL" (d: lib.generators.mkLuaInline ''hl.plugin.hy3.move_focus("${d}", { visible = true, wrap = false })''))
            (hjkl "${mod} + SHIFT" (d: lib.generators.mkLuaInline ''hl.plugin.hy3.move_window("${d}", { once = true })''))
            (hjkl "${mod} + CONTROL + SHIFT" (d: lib.generators.mkLuaInline ''hl.plugin.hy3.move_window("${d}", { once = true, visible = true })''))

            (
              9
              |> lib.genList (n: n + 1 |> toString)
              |> map (ws: [
                {
                  _args = [
                    "${mod} + ${ws}"
                    (lib.generators.mkLuaInline ''hl.dsp.focus({ workspace = "${ws}" })'')
                  ];
                }
                {
                  _args = [
                    "${mod} + SHIFT + ${ws}"
                    (lib.generators.mkLuaInline ''
                      function()
                        hl.dispatch(hl.plugin.hy3.move_to_workspace("${ws}"))
                        hl.dispatch(hl.plugin.hy3.change_focus("bottom"))
                      end
                    '')
                  ];
                }
              ])
              |> lib.concatLists
            )
          ];
        };
      };
    };
  };
}
