{
  lib,
  inputs,
  config,
  ...
}: {
  options.nixos.configurations = lib.mkOption {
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

  config.flake.nixosConfigurations = lib.flip lib.mapAttrs config.nixos.configurations (
    name: {module}: let
      evalNixos = import "${inputs.nixpkgs}/nixos/lib/eval-config.nix";
    in
      evalNixos {
        system = null;
        modules = [module];
        specialArgs = {inherit inputs;};
      }
  );
}
