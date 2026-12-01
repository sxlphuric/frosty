{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  pkgs
}:
stdenvNoCC.mkDerivation {
    pname = "alsa-ucm-conf-cros";
    version = "109a493";

    src = fetchFromGitHub {
        owner = "WeirdTreeThing";
        repo = "alsa-ucm-conf-cros";
        rev = "109a49349d5a9cd1a3a3e42c88da67453bc35ce9";
        hash = "sha256-ycm4X03WbuGS1xTD6KFgdnN+rpXQYp02SPQI8Ztl07c=";
      };

    installPhase = ''
      runHook preInstall

      mkdir -p $out/share/alsa/ucm2/conf.d

      cp -r ${pkgs.alsa-ucm-conf}/share/alsa/ucm2/. $out/share/alsa/ucm2/
      chmod -R u+w $out/share/alsa/ucm2/

      cp -r $src/ucm2/. $out/share/alsa/ucm2/
      cp -r $src/overrides/. $out/share/alsa/ucm2/conf.d/

      runHook postInstall
    '';

    meta = {
        description = "ALSA Use Case Manager configuration for Chrultrabooks";
        homepage = "https://github.com/WeirdTreeThing/alsa-ucm-conf-cros";
        downloadPage = "https://github.com/WeirdTreeThing/alsa-ucm-conf-cros";
        license = lib.licenses.bsd3;
        platforms = ["x86_64-linux"];
      };
  }
