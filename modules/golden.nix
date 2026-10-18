{
  lib,
  config,
  ...
}: {
  nixos.configurations.golden.module =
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

        nixpkgs.config.allowUnfree = true;

        system.stateVersion = "26.05";
      })
    ];
}
