{
  pkgs,
  lib,
  ...
}: let
  shellAliases = {
    ls = "eza";
    la = "eza -la";
    ll = "eza -l";
  };
  scriptsDir = ../helpers;

  scriptFiles =
    lib.filterAttrs
    (name: type: type == "regular" && lib.hasSuffix ".sh" name)
    (builtins.readDir scriptsDir);

  mkScript = file: _:
    pkgs.writeShellApplication {
      name = lib.removeSuffix ".sh" file;
      text = builtins.readFile (scriptsDir + "/${file}");
    };
in {
  home.packages = lib.mapAttrsToList mkScript scriptFiles;
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting
      fastfetch
    '';
    shellAliases = shellAliases;
  };
  programs.zsh = {
    enable = true;
    shellAliases = shellAliases;
  };
}
