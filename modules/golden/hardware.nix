{lib, ...}
: {
  nixos.configurations.golden.module = nixosArgs @ {modulesPath, ...}: {
    imports = [
      (modulesPath + "/installer/scan/not-detected.nix")
    ];

    boot.initrd.availableKernelModules = ["xhci_pci" "thunderbolt" "nvme" "usb_storage" "sd_mod"];
    boot.initrd.kernelModules = ["dm-snapshot"];
    boot.kernelModules = ["kvm-intel"];
    boot.extraModulePackages = [];

    hardware.cpu.intel.updateMicrocode = lib.mkDefault nixosArgs.config.hardware.enableRedistributableFirmware;
  };
}
