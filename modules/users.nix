{
  lib,
  config,
  ...
}: {
  options.users.lzabry.home = lib.genAttrs ["base" "gui"] (name:
    lib.mkOption {
      type = lib.types.deferredModule;
      apply = module: {
        key = name;
        imports = [module];
      };
    });
  config.nixos.modules = {
    base = {
      home-manager.users = lib.attrsets.mapAttrs (name: {home, ...}: home.base) config.users;
    };
    pc = {
      home-manager.users = lib.attrsets.mapAttrs (name: {home, ...}: home.gui) config.users;
    };
  };
}
