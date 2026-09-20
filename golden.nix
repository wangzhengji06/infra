{
  inputs,
  lib,
  config,
  ...
}: {
  options = {
    nixos.configurations.golden.module = lib.mkOption {
      type = lib.types.deferredModule;
      apply = module: {
        key = "golden";
        imports = [module];
      };
    };
  };
  config = {
    flake.nixosConfigurations.golden = let
      evalNixos = import "${inputs.nixpkgs}/nixos/lib/eval-config.nix";
    in
      evalNixos {
        system = null;
        modules = [config.nixos.configurations.golden.module];
        specialArgs = {inherit inputs;};
      };
    nixos.configurations.golden.module =
      lib.mkMerge
      [
        (nixosArgs @ {modulesPath, ...}: {
          imports = [
            (modulesPath + "/installer/scan/not-detected.nix")
          ];

          boot.initrd.availableKernelModules = ["xhci_pci" "thunderbolt" "nvme" "usb_storage" "sd_mod"];
          boot.initrd.kernelModules = ["dm-snapshot"];
          boot.kernelModules = ["kvm-intel"];
          boot.extraModulePackages = [];

          fileSystems."/" = {
            device = "/dev/mapper/vg0-root";
            fsType = "ext4";
          };

          fileSystems."/home" = {
            device = "/dev/mapper/vg0-home";
            fsType = "ext4";
          };

          fileSystems."/boot" = {
            device = "/dev/disk/by-uuid/6621-9E65";
            fsType = "vfat";
            options = ["fmask=0022" "dmask=0022"];
          };

          swapDevices = [
            {device = "/dev/mapper/vg0-swap";}
          ];

          nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
          hardware.cpu.intel.updateMicrocode = lib.mkDefault nixosArgs.config.hardware.enableRedistributableFirmware;
        })

        (nixosArgs @ {pkgs, ...}: {
          imports = [
            ./home.nix
          ];

          boot.loader.systemd-boot.enable = true;
          boot.loader.efi.canTouchEfiVariables = true;

          nix.settings.extra-experimental-features = [
            "nix-command"
            "flakes"
          ];

          networking = {
            networkmanager.enable = true;
            hostName = "golden";
          };

          time.timeZone = "Asia/Tokyo";

          users.users.lzabry = {
            isNormalUser = true;
            shell = nixosArgs.config.home-manager.users.lzabry.programs.nushell.package;
            extraGroups = [
              "wheel"
              "networkmanager"
            ];
            packages =
              (with pkgs; [
                tree
                vim
                nh
              ])
              ++ [
                config.flake.packages.x86_64-linux.pug
              ];
          };

          nixpkgs.config.allowUnfree = true;

          programs.hyprland = {
            enable = true;
            withUWSM = true;
            xwayland.enable = true;
          };

          security = {
            rtkit.enable = true;
            sudo.wheelNeedsPassword = false;
          };

          services.pipewire = {
            enable = true;
            alsa.enable = true;
            pulse.enable = true;
          };

          xdg.portal = {
            enable = true;
            extraPortals = with pkgs; [
              xdg-desktop-portal-hyprland
            ];
            config.common = {
              default = "*";
            };
          };

          environment.sessionVariables.NIXOS_OZONE_WL = "1";

          environment.systemPackages = with pkgs; [
            google-chrome
            kitty
          ];

          virtualisation.vmVariant = {
            virtualisation = {
              cores = 8;
              memorySize = 4096;
              qemu.options = ["-device virtio-balloon" "-vga none" "-display gtk,gl=on" "-monitor none" "-device virtio-vga-gl"];
            };
            users.users.lzabry.initialPassword = "";
          };

          hardware.bluetooth.enable = true;
          hardware.bluetooth.powerOnBoot = true;

          system.stateVersion = "26.05";
        })
      ];
  };
}
