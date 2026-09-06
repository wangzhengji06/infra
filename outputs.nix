inputs:
inputs.flake-parts.lib.mkFlake {inherit inputs;} {
  flake = {
    nixosConfigurations.golden = import ./golden.nix inputs;
    packages.x86_64-linux.pug = (import ./nixvim.nix inputs).config.build.package;
  };
}
