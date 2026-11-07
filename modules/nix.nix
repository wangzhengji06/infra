{
  nixos.modules.base = {pkgs, ...}: {
    nix.settings.extra-experimental-features = [
      "nix-command"
      "flakes"
      "pipe-operators"
    ];
    nix.package = pkgs.nixVersions.latest;
    nix.nixPath = ["nixpkgs=${pkgs.path}"];
  };
  git.ignore = ["/result*"];
}
