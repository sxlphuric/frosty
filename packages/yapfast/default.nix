{
  mkGithubAppImage,
  lib,
}:
mkGithubAppImage rec {
  pname = "yapfast";
  version = "0.5.1";
  owner = "yapfast";
  repo = "yapfast";
  license = lib.licenses.gpl3;
  asset = "Yapfast-${version}-x86_64.AppImage";
  hash = "sha256-RM4lv7MO8gP2e02nZVKGqjFh+WJwSA7xzwcHQGrLEzA=";
  desktopFile = "io.github.yapfast.Yapfast.desktop";
  description = "A lightweight Discord client without the web browser.";
}
