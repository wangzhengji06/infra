{
  inputs,
  config,
  lib,
  ...
}: {
  imports = ["${inputs.files}/flake-module.nix"];
  systems =
    lib.flip lib.mapAttrsToList config.nixos.configurations
    (name: {facter, ...}: facter.report.system);

  perSystem = {
    pkgs,
    system,
    ...
  }: {
    imports = ["${inputs.nixpkgs}/nixos/modules/misc/nixpkgs.nix"];
    legacyPackages = pkgs;
    nixpkgs.hostPlatform = {inherit system;};
    files.writer.app = true;
  };

  debug = true;
}
