{lib, ...}: {
  users.lzabry.home.gui = homeManagerArgs @ {pkgs, ...}: let
    inherit (homeManagerArgs.config.wayland.windowManager.hyprland) mod;
    baseName = "monitors";
    hyprlandConfPath = "${homeManagerArgs.config.xdg.configHome}/hypr/${baseName}.lua";
  in {
    wayland.windowManager.hyprland = {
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
      settings.bind = [
        {
          _args = [
            "${mod} + b"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("${lib.getExe pkgs.brightnessctl} set 2%-")'')
          ];
        }
        {
          _args = [
            "${mod} + SHIFT + b"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("${lib.getExe pkgs.brightnessctl} set 2%+")'')
          ];
        }
      ];
    };
    home = {
      packages = [pkgs.brightnessctl];
      activation.hyprlandStatefulMonitorsFile = homeManagerArgs.lib.hm.dag.entryAfter ["writeBoundary"] ''
        run touch ${hyprlandConfPath}
      '';
    };
  };
}
