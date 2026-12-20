{
  description = "Nix Flake for Aeri Music Appimage";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-unstable";
  };

  outputs = inputs: {
    packages =
      builtins.mapAttrs (system: pkgs: {
        ytm-rs = pkgs.callPackage ./default.nix {};

        default = inputs.self.packages.${system}.ytm-rs;
      })
      inputs.nixpkgs.legacyPackages;
  };
}
