{ mkGithubAppImage, lib }: mkGithubAppImage rec {
    pname = "ytm-rs"; version = "0.5.2";
    owner = "grapedjuice"; repo = "ytm-rs";
    license = lib.licenses.gpl3;
    asset = "ytm-rs-${version}-linux-x86_64.AppImage";
    hash = "sha256-RJLzj/iqvFUaLjCUmwBbBVycZetb+onx5Qy7kdsd/Sk=";
    desktopFile = "ytm-rs.desktop";
    description = "Feature rich, native desktop, YouTube Music client.";
    extraPkgs = pkgs: [
          pkgs.webkitgtk_4_1
          pkgs.libsoup_3
        ];
  }
