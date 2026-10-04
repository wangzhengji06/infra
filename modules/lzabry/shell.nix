{lib, ...}: {
  nixos.modules.base = nixosArgs @ {pkgs, ...}: {
    users.users.lzabry = {
      shell = nixosArgs.config.home-manager.users.lzabry.programs.nushell.package;
      packages = lib.mkBefore (with pkgs; [
        tree
      ]);
    };

    home-manager.users.lzabry = {
      programs = {
        nushell = {
          enable = true;
          settings.edit_mode = "vi";
        };
        carapace.enable = true;
        starship = {
          enable = true;
          presets = ["nerd-font-symbols"];
        };
      };
    };
  };
}
