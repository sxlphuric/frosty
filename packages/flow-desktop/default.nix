{
  lib,
  appimageTools,
  fetchurl,
}: let
  pname = "flow-desktop";
  version = "0.1.0-beta4";

  meta = {
    description = "A modern, feature-rich YouTube and YouTube Music client with local recommendation for Desktop built with Rust and Tauri";
    homepage = "https://github.com/Flow-Tube/Flow-Desktop";
    downloadPage = "https://github.com/Flow-Tube/Flow-Desktop";
    license = lib.licenses.gpl3;
    sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
    platforms = ["x86_64-linux"];
  };

  src = fetchurl {
    url = "https://github.com/Flow-Tube/Flow-Desktop/releases/download/v${version}/Flow_${version}_linux_amd64.AppImage";
    hash = "sha256-6pcj0t/kLkzAlBbfrA4reOfWQjZmvKOmUo/KeUXuamw=";
  };

  appimageContents = appimageTools.extract {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src meta;

    extraPkgs = pkgs: [
      pkgs.openssl_3_5
      pkgs.libtiff

    ];

    extraInstallCommands = ''
      install -m 444 -D ${appimageContents}/Flow\ Beta.desktop -t $out/share/applications

      cp -r ${appimageContents}/usr/share/icons $out/share
    '';
  }
