{
  description = "Nix Flake for Yapfast Appimage";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-unstable";
  };

  outputs = inputs: {
    packages =
      builtins.mapAttrs (system: pkgs: {
        yapfast = pkgs.callPackage ./default.nix {};

        default = inputs.self.packages.${system}.yapfast;
      })
      inputs.nixpkgs.legacyPackages;
  };
}
