inputs: final: prev: let
  inherit (prev) lib;
  pkgsDir = ../packages;

  exclude = ["donacord" "plymouth-theme-chromeos"];

  extraArgs = {
  };

  fromFlake = name: inputs.${name}.packages.${final.stdenv.hostPlatform.system}.default;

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
    niri-scratchpad = fromFlake "niri-scratchpad-flake";
  }
  // lib.genAttrs [
    "agenix"
    "plymouth-theme-chromeos"
    "donacord"
    "helium"
  ]
  fromFlake
