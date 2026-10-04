{
  inputs,
  lib,
  ...
}: {
  nixos.configurations.golden.module = nixosArgs: {
    imports = [
      "${inputs.home-manager}/nixos"
    ];

    home-manager = {
      useGlobalPkgs = true;
      backupFileExtension = "backup";
      users.lzabry = {pkgs, ...}: {
        fonts.fontconfig.enable = true;
        home.stateVersion = nixosArgs.config.system.stateVersion;
        home.packages = with pkgs; [
          nerd-fonts._0xproto
          nix-diff
        ];
        programs = {
          git = {
            enable = true;
            settings = {
              merge.conflictStyle = lib.mkForce "zdiff3";
              user = {
                email = "wangzhengji06@gmail.com";
                name = "wangzhengji06";
              };
            };
          };
          mergiraf = {
            enable = true;
            enableGitIntegration = true;
          };
          difftastic = {
            enable = true;
            git.enable = true;
          };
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
  };
}
