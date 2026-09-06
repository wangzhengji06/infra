{
  inputs,
  config,
  ...
}: {
  imports = [
    "${inputs.home-manager}/nixos"
  ];

  home-manager.users.lzabry = {
    home.stateVersion = config.system.stateVersion;
    programs = {
      nushell.enable = true;
      starship.enable = true;
    };
  };
}
