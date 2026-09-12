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
    overwriteBackup = true;
    users.lzabry = {
      home.stateVersion = config.system.stateVersion;
      programs = {
        nushell.enable = true;
        starship.enable = true;
      };
    };
  };
}
