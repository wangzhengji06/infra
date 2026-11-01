{
  nixConfig = {
    abort-on-warn = true;
  };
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
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
    };
    files = {
      url = "github:mightyiam/files";
      flake = false;
    };
    import-tree = {
      url = "github:denful/import-tree";
      flake = false;
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      flake = false;
    };
  };

  outputs = inputs: import ./outputs.nix inputs;
}
