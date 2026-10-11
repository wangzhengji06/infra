{
  inputs,
  config,
  lib,
  ...
}: {
  systems =
    lib.flip lib.mapAttrsToList config.nixos.configurations
    (name: {configuration, ...}: configuration.pkgs.stdenv.hostPlatform.system);

  perSystem = {system, ...}: {
    _module.args.pkgs = import inputs.nixpkgs {
      config = {};
      inherit system;
      overlays = [];
    };
  };

  debug = true;
}
