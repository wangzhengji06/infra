{
  inputs,
  config,
  lib,
  ...
}: let
  overlay = import "${inputs.nixvim}/lib/overlay.nix";
  lib' = lib.extend overlay;
  nixvim = lib'.nixvim.evalNixvim {
    inherit (config.nixpkgs.hostPlatform) system;
    modules = [
      ({pkgs, ...}: {
        plugins.lspconfig.enable = true;
        plugins.lsp-format.enable = true;
        lsp.servers.nixd = {
          enable = true;
          config = {
            settings.nixd.formatting.command = [(lib.getExe pkgs.alejandra)];
          };
        };
      })
    ];
  };
in {
  users.users.lzabry.packages = [
    nixvim.config.build.package
  ];
}
