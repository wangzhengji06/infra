{
  inputs,
  config,
  lib,
  ...
}: {
  imports = ["${inputs.files}/flake-module.nix"];
  systems =
    lib.flip lib.mapAttrsToList config.nixos.configurations
    (name: {hardware, ...}: hardware.system);

  perSystem = perSystemArgs @ {system, ...}: {
    config = {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit (perSystemArgs.config.nixpkgs) config;
        inherit system;
        overlays = [];
      };

      files.writer.app = true;
    };
    options.nixpkgs.config.allowUnfreePackages = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [];
    };
  };

  debug = true;
}
