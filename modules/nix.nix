{
  nixos.modules.base = {
    nix.settings.extra-experimental-features = [
      "nix-command"
      "flakes"
      "pipe-operators"
    ];
  };
}
