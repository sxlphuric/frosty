  { mkGithubAppImage, lib }: mkGithubAppImage rec {
    pname = "flow-desktop"; version = "0.1.0-beta4";
    owner = "Flow-Tube"; repo = "Flow-Desktop";
    license = lib.licenses.gpl3;
    asset = "Flow_${version}_linux_amd64.AppImage";
    hash = "sha256-6pcj0t/kLkzAlBbfrA4reOfWQjZmvKOmUo/KeUXuamw=";
    desktopFile = "Flow\ Beta.desktop";
    description = "A modern, feature-rich YouTube and YouTube Music client with local recommendation for Desktop built with Rust and Tauri";
    extraPkgs = pkgs: [
          pkgs.openssl_3_5
          pkgs.libtiff
        ];
  }
