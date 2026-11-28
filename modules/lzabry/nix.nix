{
  users.lzabry.home.base = {pkgs, ...}: {
    home.packages = with pkgs; [
      nix-diff
      nix-output-monitor
      nh
    ];
  };
}
