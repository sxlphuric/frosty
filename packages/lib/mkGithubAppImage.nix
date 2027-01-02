{
  lib,
  appimageTools,
  fetchurl,
}:
{
  pname,
  version,
  owner,
  repo,
  asset,
  hash,
  desktopFile,
  description,
  license ? lib.licenses.gpl3,
  extraPkgs ? _: [],
  postInstall ? "",
}: let
  homepage = "https://github.com/${owner}/${repo}";
  src = fetchurl {
    url = "${homepage}/releases/download/v${version}/${asset}";
    inherit hash;
  };
  contents = appimageTools.extract {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src extraPkgs;
    extraInstallCommands = ''
      install -m 444 -D "${contents}/${desktopFile}" -t $out/share/applications
      cp -r ${contents}/usr/share/icons $out/share
      ${postInstall}
    '';
    meta = {
      inherit description homepage license;
      downloadPage = homepage;
      sourceProvenance = [lib.sourceTypes.binaryNativeCode];
      platforms = ["x86_64-linux"];
    };
  }
