{
  lib,
  inputs,
  config,
  ...
}: {
  options.nixos = {
    configurations = lib.mkOption {
      type = lib.types.lazyAttrsOf (lib.types.submodule (
        {name, ...}: {
          options.module = lib.mkOption {
            type = lib.types.deferredModuleWith {
              staticModules = [
                {networking.hostName = lib.mkDefault name;}
              ];
            };
          };
        }
      ));
    };
    modules = {
      pc = lib.mkOption {
        type = lib.types.deferredModule;
        apply = module: {
          key = "pc";
          imports = [module config.nixos.modules.base];
        };
      };
      base = lib.mkOption {
        type = lib.types.deferredModule;
        apply = module: {
          key = "base";
          imports = [module];
        };
      };
    };
  };

  config.flake.nixosConfigurations = lib.flip lib.mapAttrs config.nixos.configurations (
    name: {module}: let
      evalNixos = import "${inputs.nixpkgs}/nixos/lib/eval-config.nix";
    in
      evalNixos {
        system = null;
        modules = [module];
      }
  );
}
