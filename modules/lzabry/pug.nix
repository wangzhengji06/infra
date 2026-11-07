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

    perSystem = perSystemArgs @ {pkgs, ...}: {
      options.pug.configuration = lib.mkOption {
        type = lib.types.attrs;
        readOnly = true;
        default = lib'.nixvim.evalNixvim {
          modules = [
            {nixpkgs = {inherit pkgs;};}
            config.pug.module
          ];
        };
      };
      config = {
        packages.pug = perSystemArgs.config.pug.configuration.config.build.package;

        checks.pug =
          perSystemArgs.config.packages.pug;
      };
    };
  };
}
