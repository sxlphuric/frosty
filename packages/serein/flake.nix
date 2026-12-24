{
  description = "Nix Flake for Serein Appimage";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-unstable";
  };

  outputs = inputs: {
    packages =
      builtins.mapAttrs (system: pkgs: {
        serein = pkgs.callPackage ./default.nix {};

        default = inputs.self.packages.${system}.serein;
      })
      inputs.nixpkgs.legacyPackages;
  };
}
