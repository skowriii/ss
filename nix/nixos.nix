{ config, pkgs, lib, ... }:

let
	modulePath = ["programs" "ss"];

	cfg = lib.getAttrFromPath modulePath config;

	ss = pkgs.callPackage ./package.nix {};
in
{
	options = lib.setAttrByPath modulePath {
		enable = lib.mkEnableOption "ss";
		quickshellPackage = lib.mkPackageOption pkgs "quickshell" {};
	};

	config = lib.mkIf cfg.enable {
		environment = {
			systemPackages = [cfg.quickshellPackage ss];
			etc."xdg/quickshell/ss".source = "${ss}/share/quickshell/ss";
		};
	};
}
