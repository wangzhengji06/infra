inputs:
inputs.flake-parts.lib.mkFlake {inherit inputs;} {
  imports = [./golden.nix];
  flake = {
    packages.x86_64-linux.pug = (import ./nixvim.nix inputs).config.build.package;
  };
}
