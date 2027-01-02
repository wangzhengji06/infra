{
  lib,
  config,
  ...
}: {
  nixos.configurations.bernese = {
    module =
      lib.mkMerge
      [
        config.nixos.modules.pc
        config.nixos.modules.zfs
        {
          networking.hostId = "046b7483";

          boot.loader = {
            systemd-boot.enable = true;
            efi.canTouchEfiVariables = true;
          };

          fileSystems."/boot" = {
            device = "/dev/disk/by-partlabel/boot0";
            fsType = "vfat";
            options = ["umask=0077"];
          };

          system.stateVersion = "26.11";
        }
      ];
    facter.reportPath = ./bernese.facter.json;
  };
}
