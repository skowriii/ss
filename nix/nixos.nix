{ config, pkgs, lib, ... }:

let
	inherit (lib) mkIf mkEnableOption;

	modulePath = ["programs" "ss"];

	cfg = lib.getAttrFromPath modulePath config;

	ss = pkgs.callPackage ./package.nix {};
in
{
	options = lib.setAttrByPath modulePath {
		enable = mkEnableOption "ss";
		quickshellPackage = lib.mkPackageOption pkgs "quickshell" {};
		systemdService = mkEnableOption "systemd service unit";
	};

	config = mkIf cfg.enable {
		environment = {
			systemPackages = [cfg.quickshellPackage ss];
			etc."xdg/quickshell/ss".source = "${ss}/share/quickshell/ss";
		};
		systemd.user.services.ss = mkIf cfg.systemdService {
			description = "Minimal, highly configurable Quickshell configuration for Hyprland";
			after = ["graphical-session.target"];
			serviceConfig = {
				Type = "exec";
				ExecStart = "${cfg.quickshellPackage}/bin/quickshell -c ss -n";
				KillMode = "process";
			};
			wantedBy = ["graphical-session.target"];
		};
	};
}
