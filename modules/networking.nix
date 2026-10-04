{
  nixos.modules.pc = {
    networking.networkmanager.enable = true;
    users.users.lzabry.extraGroups = ["networkmanager"];
  };
}
