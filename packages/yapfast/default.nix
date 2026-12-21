{
  lib,
  appimageTools,
  fetchurl,
}: let
  pname = "yapfast";
  version = "0.5.1";

  meta = {
    description = "A lightweight Discord client without the web browser. Native, written in Rust, about 30 MB of RAM idle.";
    homepage = "https://github.com/yapfast/yapfast";
    downloadPage = "https://github.com/yapfast/yapfast";
    license = lib.licenses.gpl3;
    sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
    platforms = ["x86_64-linux"];
  };

  src = fetchurl {
    url = "https://github.com/yapfast/yapfast/releases/download/v${version}/Yapfast-${version}-x86_64.AppImage";
    hash = "sha256-RM4lv7MO8gP2e02nZVKGqjFh+WJwSA7xzwcHQGrLEzA=";
  };

  appimageContents = appimageTools.extract {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src meta;

    extraPkgs = pkgs: [
    ];

    extraInstallCommands = ''
      install -m 444 -D ${appimageContents}/io.github.yapfast.Yapfast.desktop -t $out/share/applications

      cp -r ${appimageContents}/usr/share/icons $out/share
    '';
  }
