inputs:
inputs.flake-parts.lib.mkFlake {inherit inputs;} {
  imports = [./golden.nix ./nixvim.nix ./home.nix];
}
