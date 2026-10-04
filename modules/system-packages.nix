{
  nixos.modules.pc = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      google-chrome
      kitty
    ];
  };
}
