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

    flake = {
      packages.x86_64-linux.pug =
        (
          lib'.nixvim.evalNixvim {
            system = "x86_64-linux";
            modules = [config.pug.module];
          }
        ).config.build.package;

      checks.x86_64-linux.pug =
        config.flake.packages.x86_64-linux.pug;
    };
  };
}
