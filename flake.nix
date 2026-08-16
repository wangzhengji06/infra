{
inputs = {
nixpkgs = { 
  url = "https://releases.nixos.org/nixos/unstable/nixos-26.11pre1048607.b7c2ada94fe9/nixexprs.tar.xz";
  flake = false; # only fetching the input, while true would fetch the input and evaluate the flake, inputs will have inputs
};	

};

outputs= 
inputs: 
let evalNixos = import "${inputs.nixpkgs}/nixos/lib/eval-config.nix";
in
{ nixosConfigurations.golden = evalNixos {system = null; modules = [ ./configuration.nix ];} ;  }; }
