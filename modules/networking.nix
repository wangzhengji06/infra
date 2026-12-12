{
  nixos.modules.pc = {
    networking = {
      networkmanager.enable = true;
      dhcpcd.wait = "background";
    };

    users.users.lzabry.extraGroups = ["networkmanager"];
  };
}
