{
  lib,
  appimageTools,
  fetchurl,
}: let
  pname = "serein";
  version = "1.0.0-nightly.20261224.143";

  meta = {
    description = "Tiny, Performant & 100% Native client for Discord made in Rust";
    homepage = "https://github.com/ViceVerse-cz/Serein";
    downloadPage = "https://github.com/ViceVerse-cz/Serein";
    license = lib.licenses.gpl3;
    sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
    platforms = ["x86_64-linux"];
  };

  src = fetchurl {
    url = "https://github.com/ViceVerse-cz/Serein/releases/download/v${version}/serein-v${version}-Linux-X64.AppImage";
    hash = "sha256-2j2iho8kf/Lu7BOx+MU9AE1BQvvI+dGut2RGOdALU+M=";
  };

  appimageContents = appimageTools.extract {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src meta;

    extraPkgs = pkgs: [
      pkgs.gtk4
      pkgs.webkitgtk_6_0
      pkgs.fontconfig
      pkgs.libx11
      pkgs.libxcb
      pkgs.libxcursor
      pkgs.libxi
      pkgs.libxrandr

      pkgs.gst_all_1.gst-plugins-good
      pkgs.gst_all_1.gst-plugins-base
      pkgs.gst_all_1.gst-libav
      pkgs.gst_all_1.gstreamer
      pkgs.gst_all_1.gst-plugins-bad

    ];

    extraInstallCommands = ''
      install -m 444 -D ${appimageContents}/cz.viceverse.serein.desktop -t $out/share/applications

      cp -r ${appimageContents}/usr/share/icons $out/share
    '';
  }
