# Manual installation notes (https://github.com/mightyiam/infra/blob/master/modules/storage/zfs.nix)
# Create pool storage with mountpoint=legacy, compression=zstd-3 and atime=off.
# For native encryption, set encryption=on, keyformat=passphrase and keylocation=prompt.
# Create storage/root, inheriting mountpoint=legacy. Set a quota only if needed.
# Export the pool after unmounting the installation so the first boot can import it.
{lib, ...}: {
  options.nixos.modules.zfs = lib.mkOption {
    type = lib.types.deferredModule;
    readOnly = true;
    default = {
      key = "zfs";

      fileSystems."/" = {
        device = "storage/root";
        fsType = "zfs";
      };

      boot.zfs.forceImportRoot = false;

      services.zfs.autoScrub = {
        enable = true;
        interval = "monthly";
      };
    };
  };
}
