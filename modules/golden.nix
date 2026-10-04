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

        environment.sessionVariables.NIXOS_OZONE_WL = "1";

        system.stateVersion = "26.05";
      })
    ];
}
