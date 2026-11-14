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

  perSystem = perSystemArgs @ {
    system,
    pkgs,
    ...
  }: {
    config = {
      legacyPackages = pkgs;
      _module.args.pkgs = import inputs.nixpkgs {
        inherit (perSystemArgs.config.nixpkgs) config overlays;
        inherit system;
      };

      files.writer.app = true;
    };
    options.nixpkgs = {
      config.allowUnfreePackages = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        default = [];
      };
      overlays = lib.mkOption {
        type = lib.types.listOf (lib.mkOptionType {
          name = "nixpkgs-overlay";
          description = "nixpkgs overlay";
          check = lib.isFunction;
          merge = lib.mergeOneOption;
        });
        default = [];
      };
    };
  };

  debug = true;
}
