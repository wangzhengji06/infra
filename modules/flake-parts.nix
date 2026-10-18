{
  inputs,
  config,
  lib,
  ...
}: {
  imports = ["${inputs.files}/flake-module.nix"];
  systems =
    lib.flip lib.mapAttrsToList config.nixos.configurations
    (name: {configuration, ...}: configuration.pkgs.stdenv.hostPlatform.system);

  perSystem = {system, ...}: {
    _module.args.pkgs = import inputs.nixpkgs {
      config = {};
      inherit system;
      overlays = [];
    };

    files.writer.app = true;
  };

  debug = true;
}
