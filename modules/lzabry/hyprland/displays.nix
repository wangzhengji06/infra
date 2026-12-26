{
  users.lzabry.home.gui = homeManagerArgs: let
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
    };
    home = {
      activation.hyprlandStatefulMonitorsFile = homeManagerArgs.lib.hm.dag.entryAfter ["writeBoundary"] ''
        run touch ${hyprlandConfPath}
      '';
    };
  };
}
