{
  users.lzabry.home.base = {pkgs, ...}: {
    home.packages = with pkgs; [fx];
  };
}
