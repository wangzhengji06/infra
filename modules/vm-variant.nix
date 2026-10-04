{
  nixos.modules.base = {
    virtualisation.vmVariant = {
      virtualisation = {
        cores = 8;
        memorySize = 4096;
        qemu.options = ["-device virtio-balloon" "-vga none" "-display gtk,gl=on" "-monitor none" "-device virtio-vga-gl"];
      };
      users.users.lzabry.initialPassword = "";
    };
  };
}
