{
  config,
  inputs,
  lib,
  withSystem,
  ...
}: let
  overlay = import "${inputs.nixvim}/lib/overlay.nix";
  lib' = lib.extend overlay;
in {
  options.pug.module = lib.mkOption {
    type = lib.types.deferredModule;
    apply = module: {
      key = "pug";
      imports = [module];
    };
  };

  config = {
    nixos.modules.base = {pkgs, ...}: {
      users.users.lzabry = {
        packages = [
          (withSystem pkgs.stdenv.system (perSystemArgs: perSystemArgs.config.packages.pug))
        ];
      };
    };

    perSystem = perSystemArgs @ {system, ...}: {
      packages.pug =
        (
          lib'.nixvim.evalNixvim {
            inherit system;
            modules = [config.pug.module];
          }
        ).config.build.package;

      checks.pug =
        perSystemArgs.config.packages.pug;
    };
  };
}
