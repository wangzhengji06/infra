{lib, ...}: {
  nixos.modules.base = {
    virtualisation.vmVariant = {
      options.users.users = lib.mkOption {
        type = lib.types.attrsOf (lib.types.submodule {
          initialPassword = "";
        });
      };
      config = {
        virtualisation = {
          cores = 8;
          memorySize = 4096;
          qemu.options = ["-device virtio-balloon" "-vga none" "-display gtk,gl=on" "-monitor none" "-device virtio-vga-gl"];
        };
      };
    };
  };
}
