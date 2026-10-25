{
  nixos.modules.base = nixosArgs @ {pkgs, ...}: {
    users.users.lzabry = {
      shell = nixosArgs.config.home-manager.users.lzabry.programs.nushell.package;
      packages = with pkgs; [
        tree
      ];
    };

    home-manager.users.lzabry = {
      programs = {
        nushell = {
          enable = true;
          settings.edit_mode = "vi";

          # evaluation warning: The default value of `programs.nushell.loadSessionVariables` has changed from `false` to `true`.
          #           You are currently using the legacy default (`false`) because `home.stateVersion` is less than "26.11".
          #           To silence this warning and keep legacy behavior, set:
          #             programs.nushell.loadSessionVariables = false;
          #           To adopt the new default behavior, set:
          #             programs.nushell.loadSessionVariables = true;
          loadSessionVariables = true;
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
