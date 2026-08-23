{ inputs, config, lib, ... }:
let 
overlay = import "${inputs.nixvim}/lib/overlay.nix";
lib' = lib.extend overlay;
nixvim = lib'.nixvim.evalNixvim {inherit (config.nixpkgs.hostPlatform) system;  modules=[{}];};
in
{
	users.users.lzabry.packages = 
		
		[
			nixvim.config.build.package
		]; 
}
