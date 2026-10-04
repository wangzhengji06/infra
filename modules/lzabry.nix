{
  nixos.modules.base = {
    users.users.lzabry = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
      ];
    };
  };
}
