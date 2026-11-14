{
  nixos.modules.pc = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      google-chrome
      kitty
    ];
  };
  perSystem.nixpkgs.config.allowUnfreePackages = ["google-chrome"];
}
