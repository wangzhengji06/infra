{
  nixos.modules.pc = {
    xdg.portal = {
      enable = true;
      config.common.default = "*";
    };
  };
}
