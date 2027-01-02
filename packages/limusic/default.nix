  { mkGithubAppImage, lib }: mkGithubAppImage rec {
    pname = "limusic"; version = "1.6.0";
    owner = "SimoHypers"; repo = "limusic";
    license = lib.licenses.gpl3;
    asset = "limusic_${version}_amd64.AppImage";
    hash = "sha256-BaJDz/7whzb64q4adQ5I78g+d0ffWs2A83rCs9BnvVc=";
    desktopFile = "limusic.desktop";
    description = "Feature rich, native desktop, YouTube Music client.";
    extraPkgs = pkgs: [
          pkgs.libgpg-error
        ];
    postInstall = ''
      substituteInPlace $out/share/applications/limusic.desktop \
              --replace-fail 'Exec=limusic-app' 'Exec=limusic'
    '';
  }
