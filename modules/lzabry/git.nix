{lib, ...}: {
  nixos.modules.base = {
    home-manager.users.lzabry = {
      programs = {
        git = {
          enable = true;
          settings = {
            merge.conflictStyle = lib.mkForce "zdiff3";
            user = {
              email = "wangzhengji06@gmail.com";
              name = "wangzhengji06";
            };
          };
        };
        mergiraf = {
          enable = true;
          enableGitIntegration = true;
        };
        difftastic = {
          enable = true;
          git.enable = true;
        };
      };
    };
  };
}
