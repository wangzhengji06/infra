{inputs, ...}: {
  nixos.modules.base = nixosArgs: {
    imports = [
      "${inputs.home-manager}/nixos"
    ];

    home-manager = {
      useGlobalPkgs = true;
      backupFileExtension = "backup";
      sharedModules = [
        {
          home.stateVersion = nixosArgs.config.system.stateVersion;
        }
      ];
    };
  };
}
