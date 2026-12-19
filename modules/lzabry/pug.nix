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
    nixos.modules.base = {pkgs, ...}: {
      users.users.lzabry = {
        packages = [
          pkgs.pug.config.build.package
        ];
      };
    };

    users.lzabry.home.base = {pkgs, ...}: {
      home.sessionVariables.EDITOR = lib.getExe pkgs.pug.config.build.package;
    };

    perSystem = {pkgs, ...}: {
      nixpkgs.overlays = [
        (final: prev: {
          pug = lib'.nixvim.evalNixvim {
            modules = [
              {nixpkgs.pkgs = final;}
              config.pug.module
            ];
          };
        })
      ];
      packages.pug = pkgs.pug.config.build.package;
      checks.pug = pkgs.pug.config.build.package;
    };
  };
}
