{inputs, ...}: {
  nixos.modules.base = nixosArgs: {
    imports = [
      "${inputs.home-manager}/nixos"
    ];

    environment.pathsToLink = ["/share/applications" "/share/xdg-desktop-portal"];
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";
      sharedModules = [
        {
          home.stateVersion = nixosArgs.config.system.stateVersion;
        }
      ];
    };
  };
}
