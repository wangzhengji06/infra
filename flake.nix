{
  inputs = {
    nixpkgs = {
      url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.xz";
      flake = false; # only fetching the input, while true would fetch the input and evaluate the flake, inputs will have inputs
    };
    nixvim = {
      url = "github:nix-community/nixvim";
      flake = false;
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      flake = false;
    };
  };

  outputs = inputs: let
    evalNixos = import "${inputs.nixpkgs}/nixos/lib/eval-config.nix";
  in {
    nixosConfigurations.golden = evalNixos {
      system = null;
      modules = [./configuration.nix];
      specialArgs = {inherit inputs;};
    };
    packages.x86_64-linux.pug = (import ./nixvim.nix inputs).config.build.package;
  };
}
