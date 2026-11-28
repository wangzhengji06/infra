{
  users.lzabry.home.base = {pkgs, ...}: {
    home.packages = with pkgs; [
      nerd-fonts._0xproto
    ];
  };
}
