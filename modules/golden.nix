{
  lib,
  config,
  ...
}: {
  nixos.configurations.golden = {
    module =
      lib.mkMerge
      [
        config.nixos.modules.pc
        ({pkgs, ...}: {
          boot.loader.systemd-boot.enable = true;
          boot.loader.efi.canTouchEfiVariables = true;

          time.timeZone = "Asia/Tokyo";

          users.users.lzabry = {
            packages = with pkgs; [
              vim
            ];
          };

          system.stateVersion = "26.05";

          hardware.facter.reportPath = ./golden.facter.json;

          fileSystems = {
            "/" = {
              device = "/dev/mapper/vg0-root";
              fsType = "ext4";
            };
            "/home" = {
              device = "/dev/mapper/vg0-home";
              fsType = "ext4";
            };
            "/boot" = {
              device = "/dev/disk/by-uuid/6621-9E65";
              fsType = "vfat";
              options = ["fmask=0022" "dmask=0022"];
            };
          };

          swapDevices = [
            {device = "/dev/mapper/vg0-swap";}
          ];
        })
      ];
    hardware.system = "x86_64-linux";
  };
}
