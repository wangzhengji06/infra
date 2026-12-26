{
  lib,
  inputs,
  config,
  withSystem,
  ...
}: {
  options.nixos = {
    configurations = lib.mkOption {
      type = lib.types.lazyAttrsOf (lib.types.submodule (
        configurationArgs @ {name, ...}: {
          options = {
            module = lib.mkOption {
              type = lib.types.deferredModuleWith {
                staticModules = [
                  {
                    networking.hostName = lib.mkDefault name;
                    nixpkgs.pkgs = withSystem configurationArgs.config.facter.report.system (perSystemArgs: perSystemArgs.pkgs);
                    hardware.facter = {inherit (configurationArgs.config.facter) report;};
                  }
                ];
              };
            };
            configuration = lib.mkOption {
              type = lib.types.attrs;
              readOnly = true;
              default = let
                evalNixos = import "${inputs.nixpkgs}/nixos/lib/eval-config.nix";
              in
                evalNixos {
                  system = null;
                  modules = [configurationArgs.config.module];
                };
            };

            facter = {
              reportPath = lib.mkOption {
                type = lib.types.path;
              };
              report = lib.mkOption {
                type = lib.types.attrs;
                readOnly = true;
                default = lib.fromJSON (lib.readFile configurationArgs.config.facter.reportPath);
              };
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

  config = {
    flake = {
      checks =
        config.nixos.configurations
        |> lib.mapAttrsToList
        (name: {
          configuration,
          facter,
          ...
        }: {
          ${facter.report.system}."nixosConfiguration:${name}" = configuration.config.system.build.toplevel;
        })
        |> lib.mkMerge;

      nixosConfigurations = lib.flip lib.mapAttrs config.nixos.configurations (
        name: {configuration, ...}: configuration
      );
    };
    git.ignore = ["*.qcow2"];
  };
}
