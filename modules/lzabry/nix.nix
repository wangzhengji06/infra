{
  nixos.modules.base = {pkgs, ...}: {
    users.users.lzabry = {
      packages = with pkgs; [
        nh
      ];
    };

    home-manager = {
      users.lzabry = {pkgs, ...}: {
        home.packages = with pkgs; [
          nix-diff
          nix-output-monitor
        ];
      };
    };
  };
}
