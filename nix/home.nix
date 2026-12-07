{ config, pkgs, lib, ... }:

let
	inherit (lib) types mkOption mkIf;

	modulePath = [ "programs" "ss" ];

	cfg = lib.getAttrFromPath modulePath config;

	ss = pkgs.callPackage ./package.nix {};
in
{
	options = lib.setAttrByPath modulePath {
		enable = lib.mkEnableOption "ss";
		quickshellPackage = lib.mkPackageOption pkgs "quickshell" {};
		options = mkOption {
			default = {};
			example = {
				statusBar.height = 40;
				windowTitle.enabled = false;
			};
			description = ''Settings found inside of $XDG_CONFIG_HOME/ss/Config.json.

			Modification through Settings GUI will only work if options is either not defined or defined as {}'';
			type = types.attrs;
		};
		colors = mkOption {
			default = {};
			example = { background.normal = "#000000"; };
			description = ''Colors found inside of $XDG_CONFIG_HOME/ss/Colors.json.

			Modification through Settings GUI will only work if colors is either not defined or defined as {}'';
			type = types.attrs;
		};
	};

	config = mkIf cfg.enable {
		home.packages = [ cfg.quickshellPackage ss ];
		xdg.configFile = {
			"quickshell/ss".source = "${ss}/share/quickshell/ss";
			"ss/Config.json" = mkIf (cfg.options != {}) {
				text = builtins.toJSON cfg.options;
			};
			"ss/Colors.json" = mkIf (cfg.colors != {}) {
				text = builtins.toJSON cfg.colors;
			};
		};
	};
}
