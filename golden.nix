{inputs, ...}: {
  flake.nixosConfigurations.golden = let
    evalNixos = import "${inputs.nixpkgs}/nixos/lib/eval-config.nix";
  in
    evalNixos {
      system = null;
      modules = [./configuration.nix];
      specialArgs = {inherit inputs;};
    };
}
