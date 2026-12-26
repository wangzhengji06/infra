{lib, ...}: {
  users.lzabry.home.gui = homeManagerArgs: let
    inherit (homeManagerArgs.config.wayland.windowManager.hyprland) mod;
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
      };
    };
  };
}
