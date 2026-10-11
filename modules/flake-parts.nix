{inputs, ...}: {
  perSystem = {system, ...}: {
    _module.args.pkgs = import inputs.nixpkgs {
      config = {};
      inherit system;
      overlays = [];
    };
  };
}
