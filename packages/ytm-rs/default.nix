{
  lib,
  appimageTools,
  fetchurl,
}: let
  pname = "ytm-rs";
  version = "0.4.2";

  meta = {
    description = "Feature rich, native desktop, YouTube Music client.";
    homepage = "https://github.com/grapedjuice/ytm-rs";
    downloadPage = "https://github.com/grapedjuice/ytm-rs";
    license = lib.licenses.gpl3;
    sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
    platforms = ["x86_64-linux"];
  };

  src = fetchurl {
    url = "https://github.com/grapedjuice/ytm-rs/releases/download/v${version}/ytm-rs-${version}-linux-x86_64.AppImage";
    hash = "sha256-H8rvLCEJhNcjexcrkPX2/gzsf1lrIqN6UqFDQPkY9RI=";
  };

  appimageContents = appimageTools.extract {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src meta;

    extraPkgs = pkgs: [
      pkgs.webkitgtk_4_1
      pkgs.libsoup_3
    ];

    extraInstallCommands = ''
      install -m 444 -D ${appimageContents}/ytm-rs.desktop -t $out/share/applications
      substituteInPlace $out/share/applications/ytm-rs.desktop \
        --replace-fail 'Exec=ytm-rs %u' 'Exec=ytm-rs %u'

      cp -r ${appimageContents}/usr/share/icons $out/share
    '';
  }
