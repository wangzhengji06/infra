{
  nixos.modules.pc = {
    home-manager.sharedModules = [{fonts.fontconfig.enable = true;}];
  };
}
