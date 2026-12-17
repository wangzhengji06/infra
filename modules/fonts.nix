{
  nixos.modules.pc = {
    fonts.enableDefaultPackages = true;
    home-manager.sharedModules = [{fonts.fontconfig.enable = true;}];
  };
}
