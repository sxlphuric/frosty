  { mkGithubAppImage, lib }: mkGithubAppImage rec {
    pname = "serein"; version = "1.0.0-nightly.20261231.152";
    owner = "ViceVerse-cz"; repo = "serein";
    license = (lib.licenses.OR [lib.licenses.mit lib.licenses.asl20]);
    asset = "serein-v${version}-Linux-X64.AppImage";
    hash = "sha256-Nh2punGpn8hRkmY2XdM6sxoYaTFCmCMOxz5sqTRv6mw=";
    desktopFile = "cz.viceverse.serein.desktop";
    description = "Tiny, Performant & 100% Native client for Discord made in Rust";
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
  }
