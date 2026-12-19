{
  users.lzabry.home.base = {pkgs, ...}: {
    home.packages = with pkgs; [
      nix-diff
      rom
      nh
    ];
  };
}
