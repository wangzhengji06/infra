{
  nixos.modules.pc = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      ungoogled-chromium
      kitty
    ];
  };
}
