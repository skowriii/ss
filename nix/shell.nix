{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
	packages = with pkgs; [
		quickshell
		qt6.qtdeclarative
		scour
		python314Packages.python-lsp-server
	];
}
