{ pkgs }:

rec {
	ss = pkgs.callPackage ./package.nix {};
	default = ss;
}
