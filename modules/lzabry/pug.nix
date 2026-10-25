{
  config,
  inputs,
  lib,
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
    nixos.modules.base = {
      users.users.lzabry = {
        packages = [
          config.flake.packages.x86_64-linux.pug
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
