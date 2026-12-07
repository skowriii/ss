{
	description = "Minimal, highly configurable Quickshell configuration for Hyprland";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, home-manager }:
	let
		pkgs = nixpkgs.legacyPackages.x86_64-linux;
	in
	{
		packages.x86_64-linux = import ./nix/default.nix { pkgs = pkgs; };
		homeModules.default = import ./nix/home.nix;
		nixosModules.default = import ./nix/nixos.nix;
		devShells.x86_64-linux.default = import ./nix/shell.nix { pkgs = pkgs; };
	};
}
