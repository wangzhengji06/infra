{
  inputs,
  config,
  ...
}: {
  imports = [
    "${inputs.home-manager}/nixos"
  ];

  home-manager = {
    backupFileExtension = "backup";
    users.lzabry = {
      fonts.fontconfig.enable = true;
      home.stateVersion = config.system.stateVersion;
      programs = {
        git = {
          enable = true;
          settings = {
            merge.conflictstyle = "zdiff3";
            user = {
              email = "wangzhengji06@gmail.com";
              name = "wangzhengji06";
            };
          };
        };
        nushell = {
          enable = true;
          settings.edit_mode = "vi";
        };
        starship.enable = true;
      };
    };
  };
}
