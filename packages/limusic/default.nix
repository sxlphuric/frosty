{
  lib,
  stdenvNoCC,
  appimageTools,
  fetchurl,
}: let
  pname = "limusic";
  version = "1.5.0";

  meta = {
    description = "Feature rich, native desktop, YouTube Music client.";
    homepage = "https://github.com/SimoHypers/limusic";
    downloadPage = "https://github.com/SimoHypers/limusic";
    license = lib.licenses.gpl3;
    sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
    platforms = ["x86_64-linux"];
  };

  src = fetchurl {
    url = "https://github.com/SimoHypers/limusic/releases/download/v${version}/limusic_${version}_amd64.AppImage";
    hash = "sha256-RutvHVnzA6bzR9mCs/8pHlctHFvbxXEYXGjp0tIlXtQ=";
  };

  appimageContents = appimageTools.extract {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src meta;

    extraPkgs = pkgs: [
      pkgs.libgpg-error
    ];

    extraInstallCommands = ''
      install -m 444 -D ${appimageContents}/limusic.desktop -t $out/share/applications
      substituteInPlace $out/share/applications/limusic.desktop \
        --replace-fail 'Exec=limusic-app' 'Exec=limusic'

      cp -r ${appimageContents}/usr/share/icons $out/share
    '';
  }
