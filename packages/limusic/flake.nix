{
  description = "Nix Flake for Limusic appimage";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-unstable";
  };

  outputs = inputs: {
    packages =
      builtins.mapAttrs (system: pkgs: {
        limusic = pkgs.callPackage ./default.nix {};

        default = inputs.self.packages.${system}.limusic;
      })
      inputs.nixpkgs.legacyPackages;
  };
}
