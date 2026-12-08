{ stdenv, fetchzip, quickshell, makeWrapper, coreutils, gawk, gnused, lib }:

stdenv.mkDerivation rec {
	pname = "ss";
	version = "2026.12.8.1";
	src = fetchzip {
		url = "https://github.com/skowriii/ss/releases/download/v${version}/ss-v${version}.zip";
		sha256 = "sha256:1bpk69zgpmx2lfplazaqmggixvsl7sxhcnirsj8prvd0hd5lzyvz";
		stripRoot = false;
	};
	nativeBuildInputs = [makeWrapper];
	runtimeDependencies = [quickshell];
	installPhase = ''
		runHook preInstall

		mkdir -p $out/share/quickshell/ss/
		cp -r . $out/share/quickshell/ss/

		install -D -m 0755 ./Scripts/sscli/sscli.sh $out/bin/sscli

		runHook postInstall
	'';
	postFixup = ''
		wrapProgram $out/bin/sscli \
			--set PATH ${lib.makeBinPath [
				quickshell
				coreutils
				gawk
				gnused
			]}
	'';
	meta = {
		description = "Minimal, highly configurable Quickshell configuration for Hyprland.";
		homepage = "https://github.com/skowriii/ss";
		downloadPage = "https://github.com/skowriii/ss/releases/latest";
		changelog = "https://github.com/skowriii/ss/releases/latest";
		platforms = builtins.attrNames { x86_64-linux = "x86_64-linux"; };
		mainProgram = "sscli";
	};
}
