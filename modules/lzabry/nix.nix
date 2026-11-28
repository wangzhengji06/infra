{
  nixos.modules.base = {
    home-manager = {
      users.lzabry = {pkgs, ...}: {
        home.packages = with pkgs; [
          nix-diff
          nix-output-monitor
          nh
        ];
      };
    };
  };
}
