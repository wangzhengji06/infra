{lib, ...}: {
  users.lzabry.home.gui = homeManagerArgs @ {pkgs, ...}: {
    config = let
      inherit (homeManagerArgs.config.wayland.windowManager.hyprland) mod;
    in {
      programs.kitty = {
        enable = true;
        settings = {
          remember_window_size = "no";
        };
      };
      wayland.windowManager.hyprland = {
        settings = {
          bind = [
            {
              _args = [
                "${mod} + RETURN"
                (lib.mkLuaInline ''hl.dsp.exec_cmd("${lib.getExe pkgs.kitty}")'')
              ];
            }
          ];
        };
      };
    };
  };
}
