{
  lib,
  config,
  ...
}: {
  options.users.lzabry.home.base = lib.mkOption {
    type = lib.types.deferredModule;
    apply = module: {
      key = "base";
      imports = [module];
    };
  };
  config.nixos.modules.base = {
    home-manager.users = lib.attrsets.mapAttrs (name: {home, ...}: home.base) config.users;
  };
}
