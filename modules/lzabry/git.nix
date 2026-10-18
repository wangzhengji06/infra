{lib, ...}: {
  nixos.modules.base = {
    home-manager.users.lzabry = {
      programs = {
        git = {
          enable = true;
          settings = {
            alias.clone-bare-with-refspec = "clone --bare --config remote.origin.fetch=+refs/heads/*:refs/remotes/origin/*";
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
