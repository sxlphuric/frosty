final: prev: let
  inherit (prev) lib;
  pkgsDir = ../packages;

  exclude = ["donacord" "plymouth-theme-chromeos"];

  extraArgs = {

  };

  discovered =
    lib.filterAttrs
    (name: type:
      type == "directory"
      && !(builtins.elem name exclude)
      && builtins.pathExists (pkgsDir + "/${name}/default.nix"))
    (builtins.readDir pkgsDir);
in
  builtins.mapAttrs
  (name: _: final.callPackage (pkgsDir + "/${name}") (extraArgs.${name} or {}))
  discovered
  // {
    mkGithubAppImage = final.callPackage ../packages/lib/mkGithubAppImage.nix {};
  }
