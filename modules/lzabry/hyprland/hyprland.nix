{lib, ...}: {
  users.lzabry.home.gui = homeManagerArgs: let
    inherit (homeManagerArgs.config.wayland.windowManager.hyprland) mod;
    baseName = "monitors";
    hyprlandConfPath = "${homeManagerArgs.config.xdg.configHome}/hypr/${baseName}.lua";
  in {
    options.wayland.windowManager.hyprland.mod = lib.mkOption {
      type = lib.types.str;
      default = "SUPER";
    };
    config = {
      wayland.windowManager.hyprland = {
        enable = true;
        settings = {
          bind = [
            {
              _args = [
                "${mod} + SHIFT + CTRL + q"
                (lib.generators.mkLuaInline ''hl.dsp.exit()'')
              ];
            }
          ];
        };
        # https://wiki.hypr.land/configuring/core/monitors/, example:
        #
        # ``` lua
        # hl.monitor({
        #   output = "DP-1",
        #   mode = "3840x2160@120",
        #   scale = 1.0,
        #   position = "auto-right",
        #   vrr = true,
        # })
        # ```
        extraConfig = ''
          require("${baseName}")
        '';
      };
      home = {
        activation.hyprlandStatefulMonitorsFile = homeManagerArgs.lib.hm.dag.entryAfter ["writeBoundary"] ''
          run touch ${hyprlandConfPath}
        '';
      };
    };
  };
}
