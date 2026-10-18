{
  nixos.modules.pc = {
    home-manager.users.lzabry = {
      programs = {
        gh = {
          enable = true;
          settings.git_protocol = "ssh";
        };
      };
    };
  };
}
