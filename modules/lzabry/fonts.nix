{
  nixos.modules.pc = {
    home-manager.users.lzabry = {pkgs, ...}: {
      home.packages = with pkgs; [
        nerd-fonts._0xproto
      ];
    };
  };
}
